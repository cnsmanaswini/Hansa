import { render, screen } from '@testing-library/react';
import { describe, expect, it } from 'vitest';
import en from '../i18n/messages/en.json';
import GooseLogo from '../components/GooseLogo';
import { BRAND } from './brand';

// "goose" written as a product name, as opposed to technical identifiers such as
// .goosehints, goose:// links, GOOSE_* variables or paths, which stay unchanged.
const PRODUCT_NAME = /(?<![\w./:@\-{])goose(?![\w\-/]|:\/\/)/i;

describe('Hansa branding', () => {
  it('identifies the product as BharatGen Hansa', () => {
    expect(BRAND.appName).toBe('Hansa');
    expect(BRAND.productName).toBe('BharatGen Hansa');
  });

  it('renders the Hansa mark as the app logo', () => {
    render(<GooseLogo />);
    expect(screen.getByRole('img', { name: 'Hansa' })).toBeInTheDocument();
  });

  it('does not present goose as the product in English UI strings', () => {
    const offenders = Object.entries(en as Record<string, { defaultMessage: string }>)
      .filter(([, { defaultMessage }]) => PRODUCT_NAME.test(defaultMessage))
      .map(([id, { defaultMessage }]) => `${id}: ${defaultMessage}`);
    expect(offenders).toEqual([]);
  });
});
