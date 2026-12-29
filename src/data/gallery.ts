import type { ImageMetadata } from 'astro';

const thumbs = import.meta.glob<ImageMetadata>('../assets/thumbs/*.webp', { eager: true, import: 'default' });
const fulls = import.meta.glob<ImageMetadata>('../assets/full/*.webp', { eager: true, import: 'default' });

// Order runs down each column, left to right. This order keeps the three desktop columns level.
const photos: [name: string, alt: string][] = [
  ['teal-hair', 'Elie with teal hair, holding a small medieval mace against dark ivy'],
  ['projection', 'Black and white double image of Elie holding a dog'],
  ['evil-dead', 'Elie with violet hair in an Evil Dead slip dress and leg harness'],
  ['magenta-smoke', 'Elie seated on the floor in magenta light and smoke'],
  ['tall-grass', 'Elie in a khaki jacket and headscarf, eyes closed in tall grass'],
  ['velvet-fishnet', 'Black velvet top, printed shorts, fishnets and leg harness against a wood door'],
  ['firelight', 'Elie in firelight with fishnet gloves, studded cuffs and stage blood'],
  ['night-pair', 'Elie and another model outdoors at night in stage blood'],
  ['pink-wall', 'Elie and another model crouched against a hot pink wall'],
  ['ringer-tee', 'Elie with violet hair in a red-trimmed ringer tee, hands on hips'],
  ['red-light', 'Elie crouched in darkness under red light'],
  ['evil-dead-full', 'Full-length portrait in an Evil Dead slip dress and buckled platform boots'],
  ['rainbow-fishnet', 'Rainbow-lit fishnets and turquoise heels against a magenta wall'],
];

export const gallery = photos.map(([name, alt]) => ({
  alt,
  thumb: thumbs[`../assets/thumbs/${name}@2x.webp`],
  full: fulls[`../assets/full/${name}@2x.webp`],
}));
