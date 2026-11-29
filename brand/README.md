# Bugboo logo kit

The mark: a robot head with a screen face. Its left antenna is the issue icon, its right antenna is the pull-request arrow answering it. Issue in, PR out, merged.

## Files
| Folder | What | Use |
| --- | --- | --- |
| `master/` | `bugboo-symbol.svg`, `bugboo-symbol-small.svg`, `bugboo-horizontal.svg` | Edit these; everything else is generated |
| `symbol/` | Black, white, square, favicon, app icon (SVG + 512/1024 PNG) | README, social avatar, docs |
| `lockup/` | Symbol + "bugboo" wordmark, black and white (SVG + 1200 PNG) | Site header, slides, README banner |
| `web-icons/` | `favicon.ico`, PNG icons, `site.webmanifest`, `head-snippet.html` | Drop into the site's public folder; paste the snippet into `<head>` |

## Rules
- **Below 48 px use the small cut** (`bugboo-symbol-small.svg`): heavier antennae, no dot in the issue ring. The favicon and app icon already use it.
- **Clear space:** keep empty space around the logo at least the height of the screen's eyes (about 1/10 of the symbol height).
- **Minimum size:** symbol 16 px; horizontal lockup 96 px wide.
- **Colours (H1 light + H4 dark):** red appears only on the issue antenna and on accent words.
  | Role | Light | Dark |
  | --- | --- | --- |
  | Background | `#FAFAF7` | `#111111` |
  | Ink (robot, text) | `#111111` | `#F5F5F2` |
  | Issue red / accent | `#E5322D` | `#FF4B3E` |
  App icon: white robot, red issue, on a `#111111` tile (`master/bugboo-app-icon-color.svg`). One-colour black or white versions stay valid where colour can't be used.
- **Fonts:** Plus Jakarta Sans for headlines (800) and body (400/600); JetBrains Mono for code. Both free Google Fonts. The "bugboo" wordmark is custom-drawn; never retype it in a font.
- **Don't:** stretch, rotate, recolour the antennae separately, add shadows or gradients, put the mark on busy photos, or swap the issue and PR sides.

## Notes
- The issue and pull-request icons are redrawn in Bugboo's own geometry, not copied from GitHub artwork.
- The wordmark is drawn as rounded strokes. For print or sign-making, convert strokes to outlines in a vector editor first.
- No trademark search has been done. Run one before filing or launching publicly.
