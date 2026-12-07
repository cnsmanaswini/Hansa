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

## Replacing the placeholder with the official BharatGen logo

Until official artwork is supplied the temporary mark stays in place; the build
never depends on the final logo.

### What to provide

| Asset | Format | Notes |
|---|---|---|
| Full-colour mark | **SVG** (preferred) or PNG ≥ 1024×1024, transparent background | Square, logo centred with ~8–10% padding. Used for app icons and in-app logo |
| Monochrome mark | SVG or PNG ≥ 88×88, black on transparent | Tray / menu-bar icon (macOS requires a single-colour template image) |
| Horizontal lockup (optional) | SVG or PNG, transparent | Mark + "BharatGen Hansa" wordmark, for the Windows installer header |

Do not use a screenshot or a logo on a white background for icons: Windows and
macOS show the background as a white square.

### Where each surface comes from

| Surface | File(s) | Size / format |
|---|---|---|
| In-app logo, splash, loading, onboarding, chat watermark | `src/branding/HansaMark.tsx` (inline SVG, `viewBox="0 0 24 24"`) | Vector; paste the official SVG paths here |
| Master artwork (kept for regeneration) | `src/branding/assets/hansa-app-icon.svg`, `hansa-glyph.svg` | SVG |
| Windows `.exe`, taskbar, Start menu, installer icon | `src/images/icon.ico` | Multi-size ICO: 16, 24, 32, 48, 64, 128, 256 px |
| macOS app / Dock icon | `src/images/icon.icns` | ICNS up to 1024 px |
| Linux window/launcher icon, deb/rpm | `src/images/icon.png` | 1024×1024 PNG |
| High-DPI copy | `src/images/icon@2x.png` | 2048×2048 PNG |
| Flatpak | `src/images/icon-512.png`, `src/images/icon.svg` | 512×512 PNG, SVG |
| Glyph | `src/images/glyph.svg` | SVG, mark only |
| Tray / menu bar (all platforms) | `src/images/iconTemplate.png`, `iconTemplate@2x.png` | 22×22 and 44×44, black + alpha |
| Tray with update badge | `src/images/iconTemplateUpdate.png`, `iconTemplateUpdate@2x.png` | 22×22 and 44×44 |
| Windows installer sidebar (Stage 2, installer artwork) | `electron-builder.nsis.sidebar.bmp` | 164×314 BMP |
| Windows installer header (Stage 2, installer artwork) | `electron-builder.nsis.header.bmp` | 150×57 BMP |

File names must stay the same: `forge.config.ts`, `electron-builder.nsis.yml` and
the tray code reference these paths.

### Steps

1. Put the official master files in `src/branding/assets/` (e.g. `bharatgen-mark.svg`,
   `bharatgen-mark-mono.svg`).
2. Replace the SVG content of `HansaMark.tsx` with the official paths (keep the
   component name, `className` prop, `role="img"` and `aria-label`).
3. Regenerate `src/images/*` from the master (adapt `scripts/generate-brand-icons.py`
   to load the official PNG/SVG instead of drawing the placeholder), or export the
   sizes above directly from design tools.
4. Update the colours in `brand.ts` and the `--brand-*` variables in
   `src/styles/main.css` to the official palette.
5. Run `pnpm run lint:check` and `pnpm run test:run -- src/branding`, then
   rebuild the app.
