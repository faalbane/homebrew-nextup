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

---

## Agent Onboarding & Contributor Reference

> **Agent Quick Start:** Read this `README.md` before editing code. See `AGENTS.md` and `CLAUDE.md` for universal contributor norms.

### Overview & Live Status
- **Repository:** `faalbane/homebrew-nextup` (Public, default branch `main`)
- **Primary Stack:** Homebrew Tap, Shell scripts
- **Live URLs / Domains:** Use only endpoints explicitly documented in this repository or its workflows (none fabricated).

### Repository Map
| Path | Role |
|---|---|
| `Casks` | Homebrew Cask definitions |
| `LICENSE` | Repository directory or file |
| `README.md` | Primary repository overview and agent onboarding |
| `bump.sh` | Shell script |

### Local Setup & Verification
No automated build/test manifest (`package.json`, `Package.swift`, `Cargo.toml`, `pyproject.toml`, `Makefile`) was detected at the repository root. Inspect the files listed in the Repo Map above.

### Environment & Secrets (Names Only)
Never commit, print, echo, or paste real secret values.

**GitHub Actions Secret Names:**
- None currently configured in GitHub Actions secrets (`gh secret list` returned none).

**Detected Environment Variable Names:**
- None detected in top-level manifests or `.env.example`.

### CI/CD, Deployment & Rollback
- `ci.yml` (ci): triggers on push, pull_request, workflow_dispatch.
- **Rollback:** Never force-push `main`. Roll back by reverting the offending commit on `main` (`git revert --no-edit <sha> && git push origin main`).

### Persistent State Guardrails & Contributor Rules
- Never commit `.env` files, API keys, credentials, or production user data.
- Keep persistent state outside deploy/build output directories when deploying to hosts or VMs.
- Run local verification checks before pushing, and update this `README.md` whenever architecture, commands, workflows, or env/secret names change.
- Keep documentation and user-facing text free of em dashes and en dashes.
