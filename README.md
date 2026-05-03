# Islands Light

A light color theme for VS Code, derived from [bwya77/vscode-dark-islands](https://github.com/bwya77/vscode-dark-islands).

This is just the light counterpart I needed for myself. All the original "islands" visual language (rounded floating panels, glass borders, pill-shaped activity bar) is preserved, re-tuned for a paper background.

![Islands Light](assets/screenshot-light.png)

## What's in here

- `themes/islands-light.json` — the light color theme (342 UI keys, 60 token color rules, JetBrains Light style syntax)
- `themes/islands-dark.json` — the original dark theme, untouched
- `settings-light.json` — Custom UI Style overrides re-tuned for a light canvas (rounded panels, hairline borders, capsule activity bar, etc.)
- `animations-light.css` — light-mode aurora border / entrance animations
- `install-light.sh` — installs the theme into VS Code / Cursor / VS Code Insiders
- `merge-light-settings.py` — merges the Custom UI Style block into your existing user `settings.json` without overwriting other keys

## Install (theme only — minimal)

```bash
./install-light.sh
```

Then `Cmd+Shift+P` → `Color Theme` → **Islands Light**.

You'll get the colors but **not** the rounded panels / glass borders / capsule activity bar. Those are CSS, not theme JSON — see next section.

## Install (theme + glass UI)

The "islands" feel requires the [Custom UI Style](https://marketplace.visualstudio.com/items?itemName=subframe7536.custom-ui-style) extension, which injects CSS by patching VS Code's `workbench.html`.

```bash
# 1. install the theme
./install-light.sh

# 2. install Custom UI Style
code --install-extension subframe7536.custom-ui-style --force

# 3. merge the light-mode CSS rules into your user settings.json
#    (this preserves all your existing keys)
python3 merge-light-settings.py \
  "$HOME/Library/Application Support/Code/User/settings.json"

# Cursor:
python3 merge-light-settings.py \
  "$HOME/Library/Application Support/Cursor/User/settings.json"
```

Then:

1. **Fully quit** VS Code (`Cmd+Q`, not just close window)
2. Reopen, wait a few seconds for extensions to activate
3. `Cmd+Shift+P` → run `Custom UI Style: Reload`
4. VS Code restarts with the patched CSS
5. The "Your Code installation appears to be corrupt" banner is expected — gear icon → Don't Show Again

To roll back the CSS injection: `Cmd+Shift+P` → `Custom UI Style: Rollback`.

## Color reasoning (for tweaking)

The light palette is not a naive inversion of the dark one. Key differences:

| Token | Dark (upstream) | Light (this fork) | Why |
|---|---|---|---|
| canvas (gutter behind panels) | `#121216` | `#ececef` | Slightly cooler than panels so islands "lift" |
| panel surface | `#181a1d` | `#fafafa` | Off-white, warmer than canvas |
| editor background | `#181a1d` | `#ffffff` | Pure white for max text contrast |
| primary fg | `#bcbec4` | `#3b3b3b` | Charcoal, not pure black |
| brand blue | `#548af7` | `#3a72d6` | Lower saturation, bright blue burns on white |
| keyword | `#cf8e6d` (warm orange) | `#0033b3` (deep blue) | JetBrains Light uses navy keywords |
| string | `#6aab73` | `#4a8a52` | Same hue, darker value |
| type / class | `#c77dbb` (pink) | `#9a3f8d` (mulberry) | Same hue, darker for legibility |
| function | `#56a8f5` | `#00627a` (teal) | JetBrains Light uses teal for functions |

CSS-side flip: the dark version uses `rgba(255,255,255,...)` highlights to fake "light from above" on a dark canvas. The light version flips to `rgba(255,255,255,0.9)` highlights + `rgba(0,0,0,0.05)` shadows to keep the same "top-lit" direction on a paper canvas.

## Credits & License

- **Upstream:** [bwya77/vscode-dark-islands](https://github.com/bwya77/vscode-dark-islands) (MIT License). All UI structure, CSS architecture, and the original dark color theme are by [bwya77](https://github.com/bwya77).
- **This fork** adds the light color theme and a light-mode adaptation of the Custom UI Style rules.
- License: MIT (same as upstream). See `NOTICE.md` for details on what changed.
