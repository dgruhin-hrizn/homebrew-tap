# Dashledge Homebrew tap

```sh
brew tap dgruhin-hrizn/tap
brew trust dgruhin-hrizn/tap
brew install --cask dashledge
```

Homebrew asks you to trust a tap that isn't its own before it loads a cask from it. That's the second line.

Dashledge puts live widgets on your Mac desktop and the CORSAIR XENEON EDGE touchscreen. Free and open source, for Apple silicon Macs on macOS 11 or later. See https://dashledge.com.

Dashledge updates itself, so `brew upgrade` leaves it alone unless you pass `--greedy`. A scheduled workflow moves the cask to each new release.
