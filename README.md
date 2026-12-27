# homebrew-tap

Homebrew tap for [s2t](https://github.com/alialjaffer/s2t), a CLI that decodes Kubernetes Secrets into readable key/value pairs.

## Install

```bash
brew install alialjaffer/tap/s2t
```

## Updates

The release workflows of subBar and tvBar call `.github/workflows/update-formula.yml`, which sets the new `url` and `sha256`. If an app needs a newer macOS version, change `depends_on macos:` by hand.
