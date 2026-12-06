---
name: check
description: Run this project's safe verification (ESLint + TypeScript type-check) without a production build. Use before committing or after edits to pages/ or components/.
---

# Project check

Run from the repository root, in order, and report each result:

1. `pnpm install --frozen-lockfile` — only if `node_modules/` is missing.
2. `pnpm lint`
3. `pnpm exec tsc --noEmit`

Rules (from AGENTS.md):
- **Never** run `pnpm build`, `npm run build` or `next build` here — it breaks HMR for the
  dev server. Use `pnpm dev` to see changes.
- If dependencies changed, update `pnpm-lock.yaml` via pnpm (not by hand) and restart the dev server.

Fix errors you introduced; list pre-existing ones separately instead of silently changing
unrelated code.
