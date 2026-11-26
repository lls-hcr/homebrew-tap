# Homebrew tap for Yamoxy

[Yamoxy](https://github.com/lls-hcr/yamoxy) (formerly KidSafe) is a free, open-source parental control app for macOS, built on Privoxy.

```bash
brew tap lls-hcr/tap
brew trust lls-hcr/tap
brew install --cask yamoxy
```

`brew trust` is required by Homebrew for taps outside the official repositories.

The cask always installs the latest release. Yamoxy then updates itself, so `brew upgrade` leaves it alone.

To uninstall:

```bash
brew uninstall --cask yamoxy           # removes the app (the system proxy is removed when Yamoxy quits)
brew uninstall --zap --cask yamoxy     # also removes settings and block lists
```

Yamoxy is signed with a Developer ID and notarized by Apple.
