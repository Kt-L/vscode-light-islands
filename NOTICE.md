# NOTICE

This project is a derivative work of:

**bwya77/vscode-dark-islands**
https://github.com/bwya77/vscode-dark-islands
Copyright (c) bwya77, MIT License

All credit for the original islands visual design (rounded floating panels, glass-style borders, pill activity bar, aurora animations, the Custom UI Style integration architecture) belongs to the upstream author.

## Changes in this fork

Added (new files):
- `themes/islands-light.json` — light color theme
- `settings-light.json` — Custom UI Style overrides re-tuned for a light canvas
- `animations-light.css` — light-mode adaptation of the upstream `animations.css`
- `install-light.sh` — install script that does not touch user settings
- `merge-light-settings.py` — non-destructive merger for the Custom UI Style block
- `README.md` — replaced; original upstream README is preserved at `README-UPSTREAM.md`
- `NOTICE.md` — this file

Modified:
- `package.json` — registers both `Islands Light` and `Islands Dark`; publisher set to `local` since this fork is not published to the VS Code Marketplace

Unchanged from upstream:
- `themes/islands-dark.json`
- `animations.css` (original dark animations)
- `settings.json` (original dark Custom UI Style overrides)
- All `bootstrap.*`, `install.*` (Windows/PowerShell), `uninstall.*` scripts
- `assets/`, `fonts/`, `flake.*`, `LICENSE` (if present)
