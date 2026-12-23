# NextUp Homebrew tap

Mac apps by [NextUp Technologies](https://nextuptechnologies.co/mac). Use the full names, so that Homebrew
[trusts](https://docs.brew.sh/Tap-Trust) only the app you ask for:

```sh
brew install --cask faalbane/nextup/quicknote
```

| App | What it does | Needs |
| --- | --- | --- |
| [`fastchrome`](https://github.com/faalbane/fastchrome) | Chromium that puts unused tabs to sleep | macOS 13, Apple silicon |
| [`meetinglens`](https://github.com/faalbane/meetinglens) | Meeting transcripts and notes made on your Mac | macOS 26, Apple silicon |
| [`meetingreminder`](https://github.com/faalbane/meetingreminder) | Counts down to your next call and opens it | macOS 14 |
| [`quickcleanse`](https://github.com/faalbane/quickcleanse) | Shows what fills your disk, cleans up what you pick | macOS 13 |
| [`quicknote`](https://github.com/faalbane/quicknote) | One note, one key press away | macOS 13 |
| [`quickquota`](https://github.com/faalbane/quickquota) | How much of your AI coding limits is left | macOS 14 |

All of them:

```sh
brew install --cask faalbane/nextup/{fastchrome,meetinglens,meetingreminder,quickcleanse,quicknote,quickquota}
```

Update with `brew upgrade`. Remove an app and its settings and data with `brew uninstall --zap <name>`.

After a release, `./bump.sh <name>` points the cask at it.
