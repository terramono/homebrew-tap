# Terrox for Homebrew

Terrox is a Terraform and OpenTofu terminal workbench. The Rust formula builds source from the private Terrox repository on macOS or Linux. Sign in to GitHub with an account that has read access. If you use GitHub CLI, `gh auth setup-git` configures Git to use that account.

```sh
git ls-remote https://github.com/terramono/terrox.git HEAD
brew install terramono/tap/terrox
terrox --version
terrox demo
```

The Rust formula installs OpenTofu and Bash, fish and Zsh completions. The demo creates a temporary local-only module. For your own module, run `terrox --dir ./infrastructure` with your usual cloud credentials. Terrox prefers Terraform when it is also on PATH.

## Release and development builds

Starting with v0.4.0 the stable formula pins a Git tag and its exact revision. To build the latest main branch, run `brew install --HEAD terramono/tap/terrox`. Repository members can also download the release archives directly.

```sh
gh release view --repo terramono/terrox
gh release download --repo terramono/terrox --pattern '*_linux_amd64.tar.gz' --pattern checksums.txt
```

Use `linux_arm64`, `darwin_arm64` or `darwin_amd64` in the pattern for other platforms. Compare the archive's SHA-256 digest with its entry in `checksums.txt`.

## Update the tap

A stable tag in the source repository triggers packaging and a macOS build and test of the source formula. The four native archives, checksums, and generated `terrox.rb` are attached to the private release. With the `HOMEBREW_TAP_TOKEN` Actions secret set to a credential with contents write access to this tap, the release job copies the formula here. Otherwise, maintainers can download the generated formula from the release and commit it here.

[Terrox source and releases](https://github.com/terramono/terrox)
