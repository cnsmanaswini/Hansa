// Hansa: the updater feed still points at the upstream goose releases
// (app-update.yml, autoUpdater.ts, githubUpdater.ts). Keep updates off so a
// Hansa build can never download and install official goose over itself.
// Re-enable only after the feed points at a Hansa release channel (Stage 2).
export const UPDATES_ENABLED = false;
export const COST_TRACKING_ENABLED = true;
export const ANNOUNCEMENTS_ENABLED = false;
export const CONFIGURATION_ENABLED = true;
export const TELEMETRY_UI_ENABLED = true;
export const DICTATION_ALLOWED_PROVIDERS: string[] | null = null;
