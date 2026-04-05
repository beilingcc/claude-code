export type DeepPartial<T> = { [P in keyof T]?: DeepPartial<T[P]> };
export type MaybePromise<T> = T | Promise<T>;
export {};
