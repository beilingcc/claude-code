/**
 * Preload script — registers shims for Bun-specific modules before any app code runs.
 * Usage: bun --preload ./shims/preload.ts run src/entrypoints/cli.tsx
 */

import { resolve, dirname } from 'path';
import { fileURLToPath } from 'url';

const __dirname = dirname(fileURLToPath(import.meta.url));
const projectRoot = resolve(__dirname, '..');
const stubsDir = resolve(projectRoot, 'stubs');

// 1. Register MACRO globals
import './macro.ts';

// 2. Register shims via Bun's plugin API
import { plugin } from 'bun';

const STUB_PACKAGES = [
  '@ant/computer-use-mcp',
  '@ant/computer-use-swift',
  '@ant/computer-use-input',
  '@ant/claude-for-chrome-mcp',
  'color-diff-napi',
  'modifiers-napi',
  'audio-capture-napi',
  'image-processor-napi',
  'url-handler-napi',
];

plugin({
  name: 'claude-code-shims',
  setup(build) {
    // Shim bun:bundle
    build.onResolve({ filter: /^bun:bundle$/ }, () => ({
      path: resolve(__dirname, 'bun-bundle.ts'),
    }));

    // Shim bun:ffi
    build.onResolve({ filter: /^bun:ffi$/ }, () => ({
      path: resolve(__dirname, 'bun-ffi.ts'),
    }));

    // Resolve stub packages
    for (const pkg of STUB_PACKAGES) {
      const escapedPkg = pkg.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
      const regex = new RegExp(`^${escapedPkg}(\\/.*)?$`);
      build.onResolve({ filter: regex }, (args) => {
        const subpath = args.path.replace(pkg, '');
        if (subpath && subpath !== '/') {
          const subFile = resolve(stubsDir, pkg, subpath.slice(1) + '.js');
          return { path: subFile };
        }
        return { path: resolve(stubsDir, pkg, 'index.js') };
      });
    }
  },
});

if (process.env.SHIM_DEBUG) {
  console.log('[shim] Preload: MACRO globals, bun:bundle/bun:ffi, and stub packages registered.');
}
