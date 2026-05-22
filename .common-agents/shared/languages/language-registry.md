<!--
Purpose: Generic language detection and command discovery rules used by all code agents.
Update when: New languages, build tools, test commands, or framework conventions are added.
-->

# Language Registry

Use this registry to infer project language, framework, test commands, and guideline scope from changed files and repository markers.

## Detection Order
1. Explicit user argument, for example `LANGUAGE=java`.
2. Repository override file, if present:
   - `.github/agent-config/languages.md`
   - `.github/agent-config/agent-config.json`
3. Changed file extensions from `git diff --name-only`.
4. Repository marker files such as `package.json`, `pom.xml`, `build.gradle`, `pyproject.toml`, `go.mod`, `.csproj`, `Cargo.toml`.
5. Fallback to `generic`.

## Language Map

| Language | Extensions | Marker Files | Common Test Commands | Common Build/Lint Commands |
|---|---|---|---|---|
| TypeScript | `.ts`, `.tsx` | `tsconfig.json`, `package.json` | `npm test`, `npm run test`, `pnpm test`, `yarn test` | `npm run build`, `npm run lint`, `pnpm lint` |
| JavaScript | `.js`, `.jsx`, `.mjs`, `.cjs` | `package.json` | `npm test`, `npm run test`, `pnpm test`, `yarn test` | `npm run build`, `npm run lint` |
| Python | `.py` | `pyproject.toml`, `requirements.txt`, `setup.py`, `tox.ini` | `pytest`, `python -m pytest`, `tox` | `ruff check .`, `flake8`, `mypy .` |
| Java | `.java` | `pom.xml`, `build.gradle`, `settings.gradle` | `mvn test`, `gradle test`, `./gradlew test` | `mvn verify`, `gradle build`, `./gradlew build` |
| C# | `.cs` | `.csproj`, `.sln` | `dotnet test` | `dotnet build`, `dotnet format --verify-no-changes` |
| Go | `.go` | `go.mod` | `go test ./...` | `go vet ./...`, `go test ./...` |
| Rust | `.rs` | `Cargo.toml` | `cargo test` | `cargo check`, `cargo clippy` |
| Ruby | `.rb` | `Gemfile`, `.ruby-version` | `bundle exec rspec`, `ruby -Itest` | `bundle exec rubocop` |
| PHP | `.php` | `composer.json` | `vendor/bin/phpunit` | `composer test`, `vendor/bin/phpstan analyse` |
| Kotlin | `.kt`, `.kts` | `build.gradle.kts`, `settings.gradle.kts` | `./gradlew test`, `gradle test` | `./gradlew build` |
| Generic | any other file | none | discover from README/CI | discover from README/CI |

## Mixed-Language Repositories
If multiple languages are present:
- Group changed files by language.
- Apply generic guidelines to all files.
- Apply language-specific guidelines only to matching files.
- Mention mixed-language scope in the review metadata.

## Command Safety
Review agents may only run read-only discovery commands. They may inspect command names but must not run mutating commands.
Fix agents may run validation commands only after edits and only when the user selected validation mode.
