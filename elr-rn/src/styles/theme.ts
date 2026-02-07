// ELR App Theme - Music Influenced Design
export const colors = {
  elrGold: '#FFD700',
  elrBlue: '#00BFFF',
  elrGlow: '#00BFFF',
  elrBackground: '#000000',
  white: '#FFFFFF',
  black: '#000000',
};

export const gradients = {
  primary: [colors.elrBlue, colors.elrGold],
  background: [colors.elrBlue, colors.elrGold],
};

export const spacing = {
  xs: 4,
  sm: 8,
  md: 12,
  lg: 16,
  xl: 20,
  xxl: 24,
};

export const borderRadius = {
  sm: 8,
  md: 12,
  lg: 16,
  xl: 20,
  full: 9999,
};

export const typography = {
  h1: {
    fontSize: 32,
    fontWeight: 'bold' as const,
  },
  h2: {
    fontSize: 24,
    fontWeight: 'bold' as const,
  },
  h3: {
    fontSize: 20,
    fontWeight: '600' as const,
  },
  body: {
    fontSize: 16,
    fontWeight: '400' as const,
  },
  caption: {
    fontSize: 12,
    fontWeight: '400' as const,
  },
};

