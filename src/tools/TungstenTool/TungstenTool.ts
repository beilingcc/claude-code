/**
 * Stub for TungstenTool — an internal-only Anthropic tool.
 * This tool is only used when USER_TYPE === 'ant'.
 */

import { buildTool } from '../../Tool.js';

export const TungstenTool = buildTool({
  name: 'tungsten' as const,
  searchHint: 'internal tungsten tool',
  async description() {
    return 'Internal Anthropic tool (not available in external builds)';
  },
  async prompt() {
    return 'This tool is not available.';
  },
  userFacingName() {
    return 'Tungsten';
  },
  inputJSONSchema: {
    type: 'object' as const,
    properties: {},
  },
  async *call() {
    yield { type: 'result' as const, data: 'TungstenTool is not available in external builds.' };
  },
});
