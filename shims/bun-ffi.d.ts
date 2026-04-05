declare module 'bun:ffi' {
  export function dlopen(...args: unknown[]): unknown;
  export function ptr(...args: unknown[]): unknown;
  export function toBuffer(...args: unknown[]): Buffer;
  export function toArrayBuffer(...args: unknown[]): ArrayBuffer;
  export const FFIType: Record<string, number>;
}
