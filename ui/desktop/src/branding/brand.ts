// Single source of truth for the user-facing product identity.
//
// Stage 1 white-labelling only changes what users see. Internal identifiers
// (the `goose` CLI binary, GOOSE_* variables, ~/.config/goose, keyring
// services, bundle IDs, the `goose://` protocol, updater repository) are
// intentionally left untouched for compatibility with existing installs.
//
// The colours below are temporary placeholders chosen to match the brand
// direction (orange primary, deep navy secondary). Replace them, and the
// assets in ./assets, once official BharatGen brand guidelines are available.

export const BRAND = {
  appName: 'Hansa',
  organization: 'BharatGen',
  productName: 'BharatGen Hansa',
  description: 'Hansa, a general-purpose AI agent by BharatGen',
  upstreamAttribution: 'Built on the open-source goose project (Apache License 2.0)',
  colors: {
    primary: '#F37021',
    primaryDark: '#FF8A3D',
    secondary: '#14213D',
    secondaryDark: '#C9D3E8',
  },
} as const;
