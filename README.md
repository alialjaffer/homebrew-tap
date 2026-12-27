# homebrew-tap

Homebrew tap for [s2t](https://github.com/alialjaffer/s2t), a CLI that decodes Kubernetes Secrets into readable key/value pairs.

## Install

```bash
brew install alialjaffer/tap/s2t
```

## Updates

The release workflows of subBar and tvBar call `.github/workflows/update-formula.yml`, which sets the new `url`, `sha256`, and minimum macOS version. The macOS version comes from `LSMinimumSystemVersion` in the app's `Resources/Info.plist`. For a new macOS release, add its Homebrew name to `scripts/update_formula.py`.
