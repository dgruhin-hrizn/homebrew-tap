# Dashledge Homebrew tap

```sh
brew install --cask dgruhin-hrizn/tap/dashledge
```

Dashledge puts live widgets on your Mac desktop and the CORSAIR XENEON EDGE touchscreen. Free and open source, for Apple silicon Macs on macOS 11 or later. See https://dashledge.com.

Dashledge updates itself, so `brew upgrade` leaves it alone unless you pass `--greedy`. A scheduled workflow moves the cask to each new release.

If Homebrew refuses to load the cask from an untrusted tap, trust it once:

```sh
brew trust dgruhin-hrizn/tap
```
