# AWC Homebrew Tap (`useawc/tap`)

Apache-2.0 Homebrew formula for installing AWC CLI releases from [useawc/awc](https://github.com/useawc/awc).

## Install

```bash
brew install useawc/tap/awc
awc version --json
awc doctor --json
```

## Upgrade and Rollback

- Upgrade: `brew update && brew upgrade useawc/tap/awc`
- Uninstall: `brew uninstall useawc/tap/awc` (preserves your repository `.awc/` config and state)

See https://useawc.dev/docs for full CLI documentation.
