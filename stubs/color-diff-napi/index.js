// Stub for color-diff-napi (native addon)
export class ColorDiff {
  constructor() {}
  diff() { return ''; }
}
export class ColorFile {
  constructor() {}
  highlight() { return ''; }
}
export function getSyntaxTheme() { return {}; }
export function diffImageToBuffer() { return Buffer.alloc(0); }
export function diffImage() { return { width: 0, height: 0, data: Buffer.alloc(0) }; }
export function getPixelColor() { return { r: 0, g: 0, b: 0, a: 0 }; }
