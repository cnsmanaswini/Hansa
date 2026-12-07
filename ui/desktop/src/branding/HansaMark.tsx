// Temporary Hansa logo mark: a stylised "H" in the brand colours.
// It is a placeholder, not an official BharatGen logo; replace this component
// and ./assets/*.svg together when final artwork is available.
//
// Colours come from the --brand-* CSS variables in styles/main.css, so the
// mark follows the active theme.
export function HansaMark({ className = '' }: { className?: string }) {
  return (
    <svg
      width="24"
      height="24"
      viewBox="0 0 24 24"
      fill="none"
      xmlns="http://www.w3.org/2000/svg"
      className={className}
      role="img"
      aria-label="Hansa"
    >
      <rect x="1" y="1" width="22" height="22" rx="5.5" fill="var(--brand-secondary, #14213D)" />
      <rect x="6" y="5.5" width="3" height="13" rx="1.5" fill="var(--brand-primary, #F37021)" />
      <rect x="15" y="5.5" width="3" height="13" rx="1.5" fill="var(--brand-primary, #F37021)" />
      <path
        d="M7.5 13.2C10 11 14 11 16.5 13.2"
        stroke="var(--brand-primary, #F37021)"
        strokeWidth="2.6"
        strokeLinecap="round"
      />
    </svg>
  );
}
