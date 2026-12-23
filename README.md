# NextUp Homebrew tap

Mac apps by [NextUp Technologies](https://nextuptechnologies.co). Use the full names, so that Homebrew
[trusts](https://docs.brew.sh/Tap-Trust) only the app you ask for:

```sh
brew install --cask faalbane/nextup/fastchrome
```

| App | What it does | Needs |
| --- | --- | --- |
| [`fastchrome`](https://github.com/faalbane/fastchrome) | Chromium that puts unused tabs to sleep | macOS 13, Apple silicon |

Update with `brew upgrade`. Remove an app and its settings and data with `brew uninstall --zap <name>`.

After a release, `./bump.sh <name>` points the cask at it.
