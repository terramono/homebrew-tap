# terrox homebrew tap

Install [terrox](https://github.com/terramono/terrox) — a Terraform TUI with visual AWS resource cards — via Homebrew.

Canonical GitHub repo: **`terramono/homebrew-tap`**. This folder is a local working copy.

## Install

```bash
brew tap terramono/tap https://github.com/terramono/homebrew-tap
brew install terrox
```

## Usage

```bash
terrox                    # run in current directory (must contain .tf files)
terrox -dir /path/to/tf   # run in specified Terraform directory
```

## Releasing a new version

The formula in **`terramono/homebrew-tap`** is updated by [GoReleaser](https://goreleaser.com) from the main repo (`.goreleaser.yaml` `brews` section).

1. Tag in `terramono/terrox`:
   ```bash
   git tag v0.x.0
   git push origin v0.x.0
   ```
2. From `terramono/terrox` on that tag:
   ```bash
   GITHUB_TOKEN=$(gh auth token) goreleaser release --clean
   ```
