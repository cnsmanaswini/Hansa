# Hansa branding

Central location for the BharatGen Hansa product identity used by the desktop app.

| File | Purpose |
|---|---|
| `brand.ts` | Product name, organisation, attribution text and brand colours |
| `HansaMark.tsx` | Logo mark component (used by `GooseLogo` and the `Goose` icon export) |
| `assets/hansa-app-icon.svg` | Master app icon (tile + mark) |
| `assets/hansa-glyph.svg` | Master mark without the tile |
| `../../scripts/generate-brand-icons.py` | Regenerates the SVG masters and the packaged icons in `src/images/` |

Theme colours are the `--brand-primary` / `--brand-secondary` CSS variables in
`src/styles/main.css` (light values on `:root`, lifted values on `.dark`, which
also covers the Aura theme). Tailwind exposes them as `brand-primary` and
`brand-secondary`.

**The mark and colours are temporary placeholders**, not an official BharatGen
logo. To replace them: update `brand.ts`, `HansaMark.tsx` and the CSS variables,
then either edit the geometry/colours in `generate-brand-icons.py` and run
`python3 scripts/generate-brand-icons.py`, or drop final artwork into
`src/images/` with the same file names (`icon.png`, `icon.ico`, `icon.icns`,
`icon.svg`, `icon-512.png`, `icon@2x.png`, `iconTemplate*.png`).

## Stage 1 scope

Changed: everything a user reads as the product name — window title, About panel
and Help menu, tray tooltip, notifications, dialogs, onboarding, settings and help
text (all 17 UI languages), the logo and app icons, Linux launcher name, macOS
permission prompts, the agent system prompts, and CLI help/banner text.

Deliberately unchanged (Stage 2, needs a migration plan):

- `productName` in `package.json`, bundle IDs, executable and installer names,
  Linux package names, Flatpak ID, updater repository and asset names
- `goose` CLI command, `goose serve`, `GOOSE_*` variables, `~/.config/goose`,
  `.goosehints`, `.goose/skills`, keyring service names
- `goose://` deep links and the `persist:goose` Electron session partition
- Rust crate names, ACP/MCP identifiers, provider IDs, storage formats
- Recipes and Skills terminology

Kept as upstream attribution: `LICENSE`, the About panel/Help menu credit line,
the README notice, and links to the goose documentation where no Hansa
equivalent exists yet.
