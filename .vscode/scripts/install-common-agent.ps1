param(
    [switch]$ListAgents,

    [string]$AgentId,

    [ValidateSet('workspace', 'user')]
    [string]$Scope = 'workspace',

    [string]$WorkspacePath = (Get-Location).Path,

    [string]$CommonAgentsRepoPath,

    [switch]$AddGitIgnore,

    [switch]$RemoveLegacyReviewFiles,

    [switch]$InstallSampleAgentConfig
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Ensure-Directory {
    param([Parameter(Mandatory = $true)][string]$Path)
    if (-not (Test-Path -LiteralPath $Path)) {
        New-Item -ItemType Directory -Path $Path -Force | Out-Null
    }
}

function Get-DefaultCommonRepoPath {
    $scriptDir = Split-Path -Parent $PSCommandPath
    return (Resolve-Path (Join-Path $scriptDir '..\..')).Path
}

function Get-CatalogPath {
    param([Parameter(Mandatory = $true)][string]$RepoPath)
    return (Join-Path $RepoPath '.common-agents/manifests')
}

function Get-AgentManifestFiles {
    param([Parameter(Mandatory = $true)][string]$RepoPath)

    $catalogPath = Get-CatalogPath -RepoPath $RepoPath
    if (-not (Test-Path -LiteralPath $catalogPath)) {
        throw "Agent catalog not found at: $catalogPath"
    }

    return Get-ChildItem -Path $catalogPath -Filter '*.json' -File
}

function Load-AgentManifest {
    param(
        [Parameter(Mandatory = $true)][string]$RepoPath,
        [Parameter(Mandatory = $true)][string]$Id
    )

    $manifestFiles = Get-AgentManifestFiles -RepoPath $RepoPath
    foreach ($mf in $manifestFiles) {
        $manifest = Get-Content -Path $mf.FullName -Raw | ConvertFrom-Json
        if ($manifest.id -eq $Id) {
            return $manifest
        }
    }

    throw "Agent '$Id' not found in catalog. Use -ListAgents to see available IDs."
}

function Build-BundledAgentContent {
    param(
        [Parameter(Mandatory = $true)][string]$RepoPath,
        [Parameter(Mandatory = $true)]$Manifest
    )

    $entryPath = Join-Path $RepoPath $Manifest.entryAgentFile
    if (-not (Test-Path -LiteralPath $entryPath)) {
        throw "entryAgentFile not found: $entryPath"
    }

    $entryContent = Get-Content -Path $entryPath -Raw

    $builder = New-Object System.Text.StringBuilder
    [void]$builder.AppendLine($entryContent.TrimEnd())
    [void]$builder.AppendLine('')
    [void]$builder.AppendLine('## Bundled Configuration')
    [void]$builder.AppendLine('Use this embedded configuration when standalone config files are not present in the target workspace.')

    foreach ($relPath in $Manifest.mergeFiles) {
        $fullPath = Join-Path $RepoPath $relPath
        if (-not (Test-Path -LiteralPath $fullPath)) {
            throw "mergeFiles entry not found: $fullPath"
        }

        $content = Get-Content -Path $fullPath -Raw
        [void]$builder.AppendLine('')
        [void]$builder.AppendLine("### Source: $relPath")
        [void]$builder.AppendLine($content.TrimEnd())
    }

    return $builder.ToString()
}


function Copy-SampleAgentConfig {
    param(
        [Parameter(Mandatory = $true)][string]$CommonRepoPath,
        [Parameter(Mandatory = $true)][string]$WorkspacePath
    )

    $sampleRoot = Join-Path $CommonRepoPath '.common-agents/samples/agent-config/.github/agent-config'
    if (-not (Test-Path -LiteralPath $sampleRoot)) {
        throw "Sample agent-config folder not found: $sampleRoot"
    }

    $targetRoot = Join-Path $WorkspacePath '.github/agent-config'
    Ensure-Directory -Path $targetRoot

    Get-ChildItem -Path $sampleRoot -File | ForEach-Object {
        $targetFile = Join-Path $targetRoot $_.Name
        if (-not (Test-Path -LiteralPath $targetFile)) {
            Copy-Item -Path $_.FullName -Destination $targetFile
        }
    }
}

function Add-GitIgnoreEntries {
    param(
        [Parameter(Mandatory = $true)][string]$RepoPath,
        [Parameter(Mandatory = $true)][string[]]$Entries
    )

    $gitIgnorePath = Join-Path $RepoPath '.gitignore'
    $header = '# Local Copilot custom agent assets'
    $allEntries = @($header) + $Entries

    if (-not (Test-Path -LiteralPath $gitIgnorePath)) {
        $allEntries -join "`r`n" | Set-Content -Path $gitIgnorePath -Encoding utf8
        return
    }

    $existing = Get-Content -Path $gitIgnorePath -Raw
    foreach ($entry in $allEntries) {
        if ($existing -notmatch [regex]::Escape($entry)) {
            Add-Content -Path $gitIgnorePath -Value $entry
        }
    }
}

if ([string]::IsNullOrWhiteSpace($CommonAgentsRepoPath)) {
    $CommonAgentsRepoPath = Get-DefaultCommonRepoPath
}

if ($ListAgents) {
    $manifestFiles = Get-AgentManifestFiles -RepoPath $CommonAgentsRepoPath
    $agents = @()
    foreach ($mf in $manifestFiles) {
        $manifest = Get-Content -Path $mf.FullName -Raw | ConvertFrom-Json
        $agents += [pscustomobject]@{
            Id          = $manifest.id
            Name        = $manifest.name
            Version     = $manifest.version
            Description = $manifest.description
        }
    }

    if ($agents.Count -eq 0) {
        Write-Output 'No agents found in catalog.'
        exit 0
    }

    $agents | Sort-Object Id | Format-Table -AutoSize | Out-String | Write-Output
    exit 0
}

if ([string]::IsNullOrWhiteSpace($AgentId)) {
    throw 'AgentId is required for install. Use -ListAgents to discover available IDs.'
}

$manifest = Load-AgentManifest -RepoPath $CommonAgentsRepoPath -Id $AgentId
$agentBody = Build-BundledAgentContent -RepoPath $CommonAgentsRepoPath -Manifest $manifest

if ($Scope -eq 'workspace') {
    $agentDir = Join-Path $WorkspacePath '.github/agents'
    Ensure-Directory -Path $agentDir

    $installFileName = $manifest.installFileName
    if ([string]::IsNullOrWhiteSpace($installFileName)) {
        $installFileName = "$($manifest.id).local.agent.md"
    }

    $agentPath = Join-Path $agentDir $installFileName
    Set-Content -Path $agentPath -Value $agentBody -Encoding utf8

    if ($AddGitIgnore) {
        Add-GitIgnoreEntries -RepoPath $WorkspacePath -Entries $manifest.gitIgnoreEntries
    }

    if ($InstallSampleAgentConfig) {
        Copy-SampleAgentConfig -CommonRepoPath $CommonAgentsRepoPath -WorkspacePath $WorkspacePath
    }

    if ($RemoveLegacyReviewFiles) {
        $pathsToRemove = @($manifest.legacyPathsToRemove)

        foreach ($p in $pathsToRemove) {
            $fullPath = Join-Path $WorkspacePath $p
            if (Test-Path -LiteralPath $fullPath) {
                Remove-Item -Path $fullPath -Recurse -Force
            }
        }
    }

    Write-Output "Installed local single-file agent '$AgentId' at: $agentPath"
    if ($AddGitIgnore) {
        Write-Output 'Updated .gitignore with local agent paths.'
    }
    if ($InstallSampleAgentConfig) {
        Write-Output 'Installed sample repo override files under .github/agent-config. Customize them for this repository.'
    }
    exit 0
}

$userPromptsFolder = $env:VSCODE_USER_PROMPTS_FOLDER
if ([string]::IsNullOrWhiteSpace($userPromptsFolder)) {
    throw 'VSCODE_USER_PROMPTS_FOLDER environment variable is not set in this shell. Use workspace scope or set the variable.'
}

$userAgentDir = Join-Path $userPromptsFolder 'agents'
Ensure-Directory -Path $userAgentDir

$installFileName = $manifest.installFileName
if ([string]::IsNullOrWhiteSpace($installFileName)) {
    $installFileName = "$($manifest.id).local.agent.md"
}

$userAgentPath = Join-Path $userAgentDir $installFileName
Set-Content -Path $userAgentPath -Value $agentBody -Encoding utf8

Write-Output "Installed user-scope single-file agent '$AgentId' at: $userAgentPath"

