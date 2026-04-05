/**
 * Shim for `bun:bundle` — Bun's build-time feature flag API.
 * At build time, feature() calls are replaced with boolean literals for dead code elimination.
 * In dev mode, we return false for all feature flags to disable internal/experimental features.
 */

const ENABLED_FEATURES = new Set<string>([
  // Uncomment any features you want to enable for debugging:
  // 'PROACTIVE',
  // 'KAIROS',
  // 'BRIDGE_MODE',
  // 'DAEMON',
  // 'VOICE_MODE',
  // 'AGENT_TRIGGERS',
  // 'MONITOR_TOOL',
  // 'COORDINATOR_MODE',
  // 'TRANSCRIPT_CLASSIFIER',
  // 'ENHANCED_TELEMETRY_BETA',
  // 'SHOT_STATS',
  // 'BASH_CLASSIFIER',
  // 'ULTRATHINK',
  // 'ULTRAPLAN',
  // 'PERFETTO_TRACING',
  // 'COMMIT_ATTRIBUTION',
  // 'CONTEXT_COLLAPSE',
  // 'TEAMMEM',
  // 'MEMORY_SHAPE_TELEMETRY',
  // 'SLOW_OPERATION_LOGGING',
  // 'TEMPLATES',
  // 'BG_SESSIONS',
  // 'BYOC_ENVIRONMENT_RUNNER',
  // 'SELF_HOSTED_RUNNER',
  // 'DUMP_SYSTEM_PROMPT',
  // 'ABLATION_BASELINE',
  // 'CHICAGO_MCP',
  // 'LODESTONE',
  // 'KAIROS_BRIEF',
  // 'POWERSHELL_AUTO_MODE',
  // 'ALLOW_TEST_VERSIONS',
]);

export function feature(name: string): boolean {
  return ENABLED_FEATURES.has(name);
}

export default { feature };
