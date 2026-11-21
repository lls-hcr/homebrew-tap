# Homebrew tap for KidSafe

[KidSafe](https://github.com/lls-hcr/kidsafe) is a free, open-source parental control app for macOS, built on Privoxy.

```bash
brew install --cask lls-hcr/tap/kidsafe
```

The cask always installs the latest release. KidSafe then updates itself, so `brew upgrade` leaves it alone.

To uninstall:

```bash
brew uninstall --cask kidsafe          # removes the app (the system proxy is removed when KidSafe quits)
brew uninstall --zap --cask kidsafe    # also removes settings and block lists
```

KidSafe is not yet notarized by Apple: on first launch, open **System Settings → Privacy & Security** and click **Open Anyway**.
