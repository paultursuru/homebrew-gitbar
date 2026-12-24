# GitBar tap

Homebrew tap for [GitBar](https://github.com/paultursuru/gitbar), an xbar plugin and CLI to follow GitHub pull requests and branches from the menu bar.

```
brew install --cask xbar
brew install paultursuru/gitbar/gitbar
gitbar install
gitbar repo add owner/name
```

Use the full name `paultursuru/gitbar/gitbar` the first time: Homebrew ignores formulae from third-party taps until you trust them, and installing by full name trusts this one.

Update with `brew update && brew upgrade gitbar`.
