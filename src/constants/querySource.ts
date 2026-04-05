export const QUERY_SOURCE = { CLI: 'cli', BRIDGE: 'bridge', SDK: 'sdk' } as const;
export type QuerySource = typeof QUERY_SOURCE[keyof typeof QUERY_SOURCE];
export {};
