param(
    [switch]$ListAgents,

    [string]$AgentId,

    [ValidateSet('workspace', 'user')]
    [string]$Scope = 'workspace',

    [string]$WorkspacePath = (Get-Location).Path,

    [string]$CommonAgentsRepoPath,

    [switch]$AddGitIgnore,

    [switch]$RemoveLegacyReviewFiles
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$newInstaller = Join-Path (Split-Path -Parent $PSCommandPath) 'install-common-agent.ps1'
if (-not (Test-Path -LiteralPath $newInstaller)) {
    throw "install-common-agent.ps1 not found at: $newInstaller"
}

& $newInstaller @PSBoundParameters
exit $LASTEXITCODE

