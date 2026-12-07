# Terrox for Homebrew

Install the Terraform and OpenTofu workbench on macOS or Linux. The tap supplies binaries for Apple Silicon, Intel x86-64 and Linux ARM64.

```sh
brew install terramono/tap/terrox
terrox --version
terrox -dir ./infrastructure
```

Install either Terraform or OpenTofu and configure your usual cloud credentials before running operations.

## Build the development version

The stable formula tracks the latest packaged release. Once the Rust rewrite is on the main branch, Homebrew can build that branch with Cargo. Rust builds also install Bash, fish and Zsh completions.

```sh
brew install --HEAD terramono/tap/terrox
```

## Publish a release

Set the package version in the Terrox Cargo manifest, refresh the lockfile, and tag the corresponding main-repository commit with the matching stable tag (for example, `v0.4.0`). Pushing the tag runs the release workflow. It tests the CLI, builds the four archives, computes their SHA-256 checksums, installs the packaged release on a macOS runner, and runs a local OpenTofu plan. It then publishes the GitHub release and copies its generated formula here.

The Terrox repository's `HOMEBREW_TAP_TOKEN` Actions secret needs contents write access to this tap. If the tap update fails after publication, fix the credential and rerun the failed job. Maintainers can also download `terrox.rb` from that GitHub release and commit it to this tap.

[Terrox source and releases](https://github.com/terramono/terrox)
