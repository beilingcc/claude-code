/**
 * Shim for `bun:ffi` — Bun's Foreign Function Interface.
 * Provides stub implementations for development/debugging.
 */

export function dlopen(..._args: unknown[]): unknown {
  throw new Error('bun:ffi dlopen is not available in shim mode');
}

export function ptr(..._args: unknown[]): unknown {
  throw new Error('bun:ffi ptr is not available in shim mode');
}

export function toBuffer(..._args: unknown[]): Buffer {
  throw new Error('bun:ffi toBuffer is not available in shim mode');
}

export function toArrayBuffer(..._args: unknown[]): ArrayBuffer {
  throw new Error('bun:ffi toArrayBuffer is not available in shim mode');
}

export const FFIType = {
  char: 0,
  int8_t: 0,
  i8: 0,
  uint8_t: 1,
  u8: 1,
  int16_t: 2,
  i16: 2,
  uint16_t: 3,
  u16: 3,
  int32_t: 4,
  i32: 4,
  uint32_t: 5,
  u32: 5,
  int64_t: 6,
  i64: 6,
  uint64_t: 7,
  u64: 7,
  double: 8,
  f64: 8,
  float: 9,
  f32: 9,
  bool: 10,
  ptr: 11,
  pointer: 11,
  void: 12,
  cstring: 13,
} as const;
