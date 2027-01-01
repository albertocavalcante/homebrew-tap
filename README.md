# Homebrew Tap

Homebrew tap for tools and apps by [@albertocavalcante](https://github.com/albertocavalcante).

## Installation

```bash
brew tap albertocavalcante/tap
```

## Available Formulas

| Formula             | Description                                                           | Install                                              |
| ------------------- | --------------------------------------------------------------------- | ---------------------------------------------------- |
| **antlers**         | Polyglot native dependency resolver for JVM ecosystems                | `brew install albertocavalcante/tap/antlers`         |
| **antlers-nightly** | Antlers nightly build (prebuilt binaries, auto-updated)               | `brew install albertocavalcante/tap/antlers-nightly` |
| **rebaze**          | CLI tool to migrate projects to Bazel                                 | `brew install albertocavalcante/tap/rebaze`          |
| **rebaze-nightly**  | Rebaze nightly build (prebuilt binaries, auto-updated)                | `brew install albertocavalcante/tap/rebaze-nightly`  |
| **bossa**           | Unified CLI for managing dev environment - workspaces, refs, packages | `brew install albertocavalcante/tap/bossa`           |
| **gvy**             | Tools for Apache Groovy (Language Server, utilities)                  | `brew install albertocavalcante/tap/gvy`             |
| **copybara**        | Tool for transforming and moving code between repositories            | `brew install albertocavalcante/tap/copybara`        |
| **sky**             | Prebuilt Starlark tools for the terminal and editor (RC)              | `brew install albertocavalcante/tap/sky`             |
| **slack**           | CLI using xoxc/cookie browser session auth                            | `brew install albertocavalcante/tap/slack`           |

## Usage

### antlers

```bash
# Install stable (builds from source)
brew install albertocavalcante/tap/antlers

# Or install nightly (prebuilt binaries)
brew install albertocavalcante/tap/antlers-nightly

# Run
antlers --help
atl --help  # alias

# Update
brew upgrade antlers
```

### rebaze

```bash
# Install stable (builds from source)
brew install albertocavalcante/tap/rebaze

# Or install nightly (prebuilt binaries)
brew install albertocavalcante/tap/rebaze-nightly

# Run
rebaze --help
rebaze analyze /path/to/project

# Update
brew upgrade rebaze
```

### bossa

```bash
brew install albertocavalcante/tap/bossa
bossa --help
```

### gvy

```bash
brew install albertocavalcante/tap/gvy
gvy-install-extension
```

Homebrew installs Java 17, the server, and a checksum-verified VSIX. The server uses
its packaged JDK even when a project sets an older `JAVA_HOME`.

The VSIX requires **VS Code API 1.144 or newer**. Cursor and VSCodium work only when
their bundled VS Code API meets that requirement; their product version is different.
An incompatible editor rejects installation, and the helper preserves its error.

Choose an editor or preview the selected command:

```bash
gvy-install-extension cursor     # compatible Cursor build
gvy-install-extension codium     # compatible VSCodium build
gvy-install-extension --dry-run  # preview without installing
gvy version                     # standalone server version
```

The helper uses PATH and standard macOS application locations, including
`~/Applications`. It does not change settings or force an incompatible installation.
For another LSP client, use `gvy` as its server command (stdio).

To update, run `brew update`, `brew upgrade gvy`, and `gvy-install-extension` again.
Uninstalling the formula does not uninstall the extension. Keep a previous VSIX for
editor rollback.

Maintainers: the release version and VS Code API requirement each have one declaration
in `Formula/gvy.rb`. Bump both artifact hashes with the release version. Tests verify
that the VSIX version and engine match the formula. Compare release `checksums.txt`
and GitHub asset digests, then fetch, audit, and test the formula. Publishing automation
is tracked in [gvy#1675](https://github.com/albertocavalcante/gvy/issues/1675).
For packaging-only fixes, increment the Homebrew revision so existing installations
upgrade; reset the revision when updating the upstream release version.

### copybara

```bash
brew install albertocavalcante/tap/copybara
copybara --help
```

### sky

Install the [Sky release candidate](https://github.com/albertocavalcante/sky/releases)
on macOS or Linux (ARM64 or x86-64). The package includes the language server
and debugger. You don't need Go.

```bash
brew install albertocavalcante/tap/sky
sky repl -e '[x * x for x in range(5)]'
```

Expect `[0, 1, 4, 9, 16]`. Run `brew upgrade albertocavalcante/tap/sky` when
the tap has a newer version.

### slack

```bash
brew install albertocavalcante/tap/slack
slack setup
slack history CRH3QF91B -n 20
slack search "deploy failed"
```

## Development

```bash
# Install dev tools
brew install dprint lefthook ghalint pinact node shellcheck shfmt

# Setup git hooks
lefthook install

# Format files
dprint fmt

# Check formatting
dprint check

# Lint GitHub Actions workflows
ghalint run -c tools/lint/ghalint.yaml
pinact run --verify -c tools/lint/pinact.yaml

# Check the audit helper and its failure paths
shellcheck tools/audit-formulas.sh
shfmt -d -i 2 tools/audit-formulas.sh
node --test tools/test-audit-formulas.mjs
```

## Links

- [antlers](https://github.com/albertocavalcante/antlers) - Native JVM dependency resolver
- [bossa](https://github.com/albertocavalcante/bossa) - Dev environment CLI
- [gvy](https://github.com/albertocavalcante/gvy) - Tools for Apache Groovy
- [copybara](https://github.com/google/copybara) - Code transformation tool (native binaries from fork)
- [rebaze](https://github.com/albertocavalcante/rebaze) - Build system migration tool
- [sky](https://github.com/albertocavalcante/sky) - Starlark toolkit
- [slack-cli](https://github.com/albertocavalcante/slack-cli) - Slack CLI with browser session auth
