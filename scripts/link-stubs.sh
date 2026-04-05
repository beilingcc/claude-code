#!/bin/bash
# Create symlinks for stub packages in node_modules
# Run after `bun install` or via `npm run postinstall`

PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$PROJECT_ROOT"

echo "[link-stubs] Creating symlinks for internal stub packages..."

mkdir -p node_modules/@ant

STUBS=(
  "@ant/computer-use-mcp"
  "@ant/computer-use-swift"
  "@ant/computer-use-input"
  "@ant/claude-for-chrome-mcp"
  "color-diff-napi"
  "modifiers-napi"
  "audio-capture-napi"
  "image-processor-napi"
  "url-handler-napi"
)

for stub in "${STUBS[@]}"; do
  target="$PROJECT_ROOT/stubs/$stub"
  link="$PROJECT_ROOT/node_modules/$stub"
  if [ -d "$target" ]; then
    rm -rf "$link"
    ln -sf "$target" "$link"
    echo "  Linked: $stub"
  fi
done

echo "[link-stubs] Done."
