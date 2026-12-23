# AsyncFor's Homebrew tap

```sh
brew tap asyncfor/tap
brew trust --cask asyncfor/tap/sharex
brew install --cask asyncfor/tap/sharex
```

| Cask | What it is |
| --- | --- |
| `sharex` | [ShareX for macOS](https://github.com/AsyncFor/ShareOSX): unofficial builds of ShareX, the screenshot and screen recording tool |

The app is not notarized by Apple, so macOS would normally block it. The cask removes the quarantine mark after installing, which skips that check: only install it if you trust the [builds of this repository's owner](https://github.com/AsyncFor/ShareOSX).

Update with `brew update && brew upgrade --cask sharex`.
