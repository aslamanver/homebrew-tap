# Homebrew tap

```bash
brew install --cask aslamanver/tap/textwatcher
brew install aslamanver/tap/gdmon
```

| Cask | What it is |
|---|---|
| `textwatcher` | [TextWatcher](https://github.com/aslamanver/textwatcher) corrects spelling and grammar in any Mac app |

After installing TextWatcher, open it from Applications. The app is signed but not notarized by Apple, so the cask removes the download mark that would make macOS block it.

| Formula | What it is |
|---|---|
| `gdmon` | [GDMon](https://github.com/aslamanver/gdmon): A fast, lightweight Google Drive sync CLI that respects ignore rules, handles multiple accounts, and transfers files in parallel written in Rust. |

After installing GDMon, go to the folder you want to sync and run `gdmon --setup`. To uninstall it, run `gdmon --uninstall` first, which removes your sign-ins and history, and then `brew uninstall gdmon`.
