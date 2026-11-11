# homebrew-tap

The Homebrew tap for Meristem. Its binary is `lane`.

```
brew install siriusbitsllc/tap/meristem
brew upgrade meristem
```

The formula downloads the release archives from
https://github.com/SiriusBitsLLC/meristem-releases and checks each one against the sha256 written in the formula.

Every commit here is made by the Meristem release script after a release is public. Each commit holds exactly two
files: this one and `Formula/meristem.rb`.
