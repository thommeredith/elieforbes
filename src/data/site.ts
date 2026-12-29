// Everything marked TK is a placeholder. Replace it here and the whole site updates.
export const site = {
  name: 'Eliette Forbes',
  email: 'TK@example.com',
  instagram: { handle: '@TK', url: '' }, // add the full URL to turn the handle into a link
  representation: 'TK',
  location: 'TK',
  measurements: [
    ['Height', 'TK'],
    ['Bust', 'TK'],
    ['Waist', 'TK'],
    ['Hips', 'TK'],
    ['Dress', 'TK'],
    ['Shoe', 'TK'],
    ['Hair', 'TK'],
    ['Eyes', 'TK'],
  ],
} as const;

export const bookingHref = `mailto:${site.email}?subject=${encodeURIComponent(`Booking ${site.name}`)}`;
