#!/bin/bash
# Generate stub files for all missing internal modules
set -e

PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$PROJECT_ROOT"

# Helper: create directory and write file
write_stub() {
  local filepath="$1"
  local content="$2"
  mkdir -p "$(dirname "$filepath")"
  echo "$content" > "$filepath"
  echo "  Created: $filepath"
}

# Helper for empty TS module
empty_ts() {
  write_stub "$1" "// Auto-generated stub for missing module
export {};"
}

# Helper for React component stub
react_stub() {
  local filepath="$1"
  local component_name="$2"
  write_stub "$filepath" "// Auto-generated stub
import React from 'react';
export function ${component_name}(_props: Record<string, unknown>) { return null; }
export default ${component_name};"
}

echo "=== Generating stub files for missing modules ==="

# ---- types/ ----
echo "[types]"
write_stub "src/types/connectorText.ts" "export type ConnectorText = string;
export type ConnectorTextBlock = { type: string; text: string };
export {};"

write_stub "src/types/fileSuggestion.ts" "export type FileSuggestion = { path: string; description?: string };
export {};"

write_stub "src/types/message.ts" "export type MessageRole = 'user' | 'assistant' | 'system';
export type SystemMessage = { role: 'system'; content: string; type?: string };
export type UserMessage = { role: 'user'; content: unknown };
export type AssistantMessage = { role: 'assistant'; content: unknown; stop_reason?: string };
export type AttachmentMessage = { role: 'user'; type: 'attachment'; content: unknown };
export type ProgressMessage = { role: 'assistant'; type: 'progress'; content: unknown };
export type SystemLocalCommandMessage = { role: 'system'; type: 'local_command'; content: unknown };
export type Message = SystemMessage | UserMessage | AssistantMessage | AttachmentMessage | ProgressMessage | SystemLocalCommandMessage;
export {};"

write_stub "src/types/messageQueueTypes.ts" "export type QueuedMessage = { id: string; content: unknown };
export {};"

write_stub "src/types/notebook.ts" "export type NotebookCell = { type: string; source: string };
export type Notebook = { cells: NotebookCell[] };
export {};"

write_stub "src/types/statusLine.ts" "export type StatusLine = { text: string; type?: string };
export {};"

write_stub "src/types/tools.ts" "export type AgentToolProgress = Record<string, unknown>;
export type BashProgress = Record<string, unknown>;
export type MCPProgress = Record<string, unknown>;
export type REPLToolProgress = Record<string, unknown>;
export type SkillToolProgress = Record<string, unknown>;
export type TaskOutputProgress = Record<string, unknown>;
export type ToolProgressData = Record<string, unknown>;
export type WebSearchProgress = Record<string, unknown>;
export {};"

write_stub "src/types/utils.ts" "export type DeepPartial<T> = { [P in keyof T]?: DeepPartial<T[P]> };
export type MaybePromise<T> = T | Promise<T>;
export {};"

# ---- constants/ ----
echo "[constants]"
write_stub "src/constants/querySource.ts" "export const QUERY_SOURCE = { CLI: 'cli', BRIDGE: 'bridge', SDK: 'sdk' } as const;
export type QuerySource = typeof QUERY_SOURCE[keyof typeof QUERY_SOURCE];
export {};"

# ---- keybindings/ ----
echo "[keybindings]"
write_stub "src/keybindings/types.ts" "export type KeyBinding = { key: string; action: string; description?: string };
export {};"

# ---- entrypoints/sdk/ ----
echo "[entrypoints/sdk]"
for f in controlTypes coreTypes.generated runtimeTypes sdkUtilityTypes settingsTypes.generated toolTypes; do
  empty_ts "src/entrypoints/sdk/${f}.ts"
done

# ---- services/ stubs ----
echo "[services]"
empty_ts "src/services/compact/cachedMCConfig.ts"
empty_ts "src/services/compact/cachedMicrocompact.ts"
empty_ts "src/services/compact/reactiveCompact.ts"
empty_ts "src/services/compact/snipCompact.ts"
empty_ts "src/services/compact/snipProjection.ts"
write_stub "src/services/contextCollapse/index.ts" "export function collapseContext() { return []; }
export {};"
empty_ts "src/services/contextCollapse/operations.ts"
empty_ts "src/services/contextCollapse/persist.ts"
write_stub "src/services/lsp/types.ts" "export type LspServerConfig = Record<string, unknown>;
export {};"
write_stub "src/services/oauth/types.ts" "export type OAuthConfig = Record<string, unknown>;
export type OAuthTokens = { accessToken?: string; refreshToken?: string };
export {};"
empty_ts "src/services/sessionTranscript/sessionTranscript.ts"
for f in featureCheck localSearch prefetch remoteSkillLoader remoteSkillState signals telemetry; do
  empty_ts "src/services/skillSearch/${f}.ts"
done
write_stub "src/services/tips/types.ts" "export type Tip = { id: string; message: string };
export {};"

# ---- commands/ stubs ----
echo "[commands]"
COMMAND_DIRS=(
  "agents-platform" "ant-trace" "assistant" "autofix-pr" "backfill-sessions"
  "break-cache" "buddy" "bughunter" "ctx_viz" "debug-tool-call" "env"
  "fork" "good-claude" "issue" "mock-limits" "oauth-refresh"
  "onboarding" "peers" "perf-issue" "remoteControlServer" "reset-limits"
  "share" "summary" "teleport" "workflows"
)
for cmd in "${COMMAND_DIRS[@]}"; do
  write_stub "src/commands/${cmd}/index.ts" "// Stub command: ${cmd}
export const command = { name: '${cmd}', description: 'Stub for ${cmd} command' };
export default command;"
done

# Individual command files
write_stub "src/commands/force-snip.ts" "export const command = { name: 'force-snip' };
export default command;"
write_stub "src/commands/proactive.ts" "export const command = { name: 'proactive' };
export default command;"
write_stub "src/commands/subscribe-pr.ts" "export const command = { name: 'subscribe-pr' };
export default command;"
write_stub "src/commands/torch.ts" "export const command = { name: 'torch' };
export default command;"

# Command sub-files
empty_ts "src/commands/install-github-app/types.ts"
empty_ts "src/commands/plugin/types.ts"
empty_ts "src/commands/plugin/unifiedTypes.ts"
write_stub "src/commands/assistant/assistant.ts" "export {};
export function launchAssistant() { return null; }"

# ---- components/ stubs ----
echo "[components]"
react_stub "src/components/AntModelSwitchCallout.tsx" "AntModelSwitchCallout"
react_stub "src/components/UndercoverAutoCallout.tsx" "UndercoverAutoCallout"
react_stub "src/components/FeedbackSurvey/useFrustrationDetection.tsx" "useFrustrationDetection"
empty_ts "src/components/FeedbackSurvey/utils.ts"
write_stub "src/components/Spinner/types.ts" "export type SpinnerProps = { message?: string };
export {};"
empty_ts "src/components/agents/new-agent-creation/types.ts"
empty_ts "src/components/mcp/types.ts"
empty_ts "src/components/ui/option.ts"
empty_ts "src/components/wizard/types.ts"
react_stub "src/components/agents/SnapshotUpdateDialog.tsx" "SnapshotUpdateDialog"
react_stub "src/components/messages/SnipBoundaryMessage.tsx" "SnipBoundaryMessage"
react_stub "src/components/messages/UserCrossSessionMessage.tsx" "UserCrossSessionMessage"
react_stub "src/components/messages/UserForkBoilerplateMessage.tsx" "UserForkBoilerplateMessage"
react_stub "src/components/messages/UserGitHubWebhookMessage.tsx" "UserGitHubWebhookMessage"
react_stub "src/components/permissions/MonitorPermissionRequest/MonitorPermissionRequest.tsx" "MonitorPermissionRequest"
react_stub "src/components/permissions/ReviewArtifactPermissionRequest/ReviewArtifactPermissionRequest.tsx" "ReviewArtifactPermissionRequest"
react_stub "src/components/tasks/MonitorMcpDetailDialog.tsx" "MonitorMcpDetailDialog"
react_stub "src/components/tasks/WorkflowDetailDialog.tsx" "WorkflowDetailDialog"

# ---- tools/ stubs ----
echo "[tools]"
TOOL_STUB_DIRS=(
  "CtxInspectTool" "ListPeersTool" "MonitorTool" "OverflowTestTool"
  "PushNotificationTool" "REPLTool" "ReviewArtifactTool"
  "SendUserFileTool" "SleepTool" "SnipTool" "SubscribePRTool"
  "SuggestBackgroundPRTool" "TerminalCaptureTool"
  "VerifyPlanExecutionTool" "WebBrowserTool" "WorkflowTool"
)

for tool in "${TOOL_STUB_DIRS[@]}"; do
  toolfile="src/tools/${tool}/${tool}.ts"
  if [ ! -f "$toolfile" ] && [ ! -f "${toolfile}x" ]; then
    write_stub "$toolfile" "// Auto-generated stub for ${tool}
export const ${tool} = null;"
  fi
done

# Tool sub-files
empty_ts "src/tools/DiscoverSkillsTool/prompt.ts"
empty_ts "src/tools/SendUserFileTool/prompt.ts"
empty_ts "src/tools/SnipTool/prompt.ts"
empty_ts "src/tools/TerminalCaptureTool/prompt.ts"
empty_ts "src/tools/VerifyPlanExecutionTool/constants.ts"
react_stub "src/tools/WebBrowserTool/WebBrowserPanel.tsx" "WebBrowserPanel"
react_stub "src/tools/WorkflowTool/WorkflowPermissionRequest.tsx" "WorkflowPermissionRequest"
write_stub "src/tools/WorkflowTool/bundled/index.ts" "export const bundledWorkflows: unknown[] = [];"
empty_ts "src/tools/WorkflowTool/constants.ts"
empty_ts "src/tools/WorkflowTool/createWorkflowCommand.ts"

# ---- utils/ stubs ----
echo "[utils]"
empty_ts "src/utils/attributionHooks.ts"
empty_ts "src/utils/attributionTrailer.ts"
empty_ts "src/utils/ccshareResume.ts"
empty_ts "src/utils/eventLoopStallDetector.ts"
empty_ts "src/utils/filePersistence/types.ts"
empty_ts "src/utils/postCommitAttribution.ts"
empty_ts "src/utils/protectedNamespace.ts"
empty_ts "src/utils/sdkHeapDumpMonitor.ts"
empty_ts "src/utils/secureStorage/types.ts"
empty_ts "src/utils/sessionDataUploader.ts"
empty_ts "src/utils/systemThemeWatcher.ts"
empty_ts "src/utils/taskSummary.ts"
empty_ts "src/utils/udsClient.ts"
empty_ts "src/utils/udsMessaging.ts"

# ---- Other directories ----
echo "[other]"
empty_ts "src/assistant/AssistantSessionChooser.ts"
empty_ts "src/assistant/gate.ts"
empty_ts "src/assistant/index.ts"
empty_ts "src/assistant/sessionDiscovery.ts"
empty_ts "src/bridge/peerSessions.ts"
empty_ts "src/bridge/webhookSanitizer.ts"
empty_ts "src/cli/bg.ts"
empty_ts "src/cli/handlers/ant.ts"
empty_ts "src/cli/handlers/templateJobs.ts"
empty_ts "src/cli/transports/Transport.ts"
empty_ts "src/coordinator/workerAgent.ts"
empty_ts "src/daemon/main.ts"
empty_ts "src/daemon/workerRegistry.ts"
empty_ts "src/environment-runner/main.ts"
empty_ts "src/hooks/notifs/useAntOrgWarningNotification.ts"
empty_ts "src/ink/cursor.ts"
empty_ts "src/ink/devtools.ts"
empty_ts "src/ink/events/paste-event.ts"
empty_ts "src/ink/events/resize-event.ts"
empty_ts "src/jobs/classifier.ts"
empty_ts "src/memdir/memoryShapeTelemetry.ts"
empty_ts "src/proactive/index.ts"
empty_ts "src/proactive/useProactive.ts"
empty_ts "src/query/transitions.ts"
empty_ts "src/self-hosted-runner/main.ts"
empty_ts "src/server/backends/dangerousBackend.ts"
empty_ts "src/server/connectHeadless.ts"
empty_ts "src/server/lockfile.ts"
empty_ts "src/server/parseConnectUrl.ts"
empty_ts "src/server/server.ts"
empty_ts "src/server/serverBanner.ts"
empty_ts "src/server/serverLog.ts"
empty_ts "src/server/sessionManager.ts"
empty_ts "src/skills/bundled/dream.ts"
empty_ts "src/skills/bundled/hunter.ts"
empty_ts "src/skills/bundled/runSkillGenerator.ts"
empty_ts "src/skills/mcpSkills.ts"
empty_ts "src/ssh/SSHSessionManager.ts"
empty_ts "src/ssh/createSSHSession.ts"
empty_ts "src/tasks/LocalWorkflowTask/LocalWorkflowTask.ts"
empty_ts "src/tasks/MonitorMcpTask/MonitorMcpTask.ts"

echo ""
echo "=== Done! Generated stubs for all missing modules ==="
