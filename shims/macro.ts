/**
 * Shim for MACRO.* build-time constants.
 * In production, these are inlined by Bun's bundler via --define.
 * For dev/debug mode, we define them as globals.
 */

const MACRO_VALUES = {
  VERSION: '1.0.0-dev',
  VERSION_CHANGELOG: '',
  PACKAGE_URL: '@anthropic-ai/claude-code',
  NATIVE_PACKAGE_URL: '@anthropic-ai/claude-code-native',
  BUILD_TIME: new Date().toISOString(),
  FEEDBACK_CHANNEL: '#claude-code-feedback',
  ISSUES_EXPLAINER: 'https://github.com/anthropics/claude-code/issues',
} as const;

(globalThis as Record<string, unknown>).MACRO = MACRO_VALUES;

export default MACRO_VALUES;
