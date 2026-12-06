# AGENTS.md

This repository is a single Next.js app (Pages Router) that powers https://agents.md.
Stack: Next.js 16, React 19, TypeScript, Tailwind CSS 4, pnpm. There is no monorepo,
no Turborepo and no test suite yet.

## Dev environment tips
- Install dependencies with `pnpm install` (pnpm only; keep `pnpm-lock.yaml` in sync and never edit it by hand).
- Start the app with `pnpm dev` (Next.js with Turbopack and hot reload) and open http://localhost:3000.
- **Do not run `pnpm build` / `next build` in an agent session.** It replaces the `.next` dev assets with
  production ones, breaks hot reload and can leave the dev server in a bad state. Do production builds
  outside the agent workflow.
- After adding or updating dependencies, restart the dev server so Next.js picks them up.
- Page entry points live in `pages/` (`index.tsx`, `_app.tsx`, `_document.tsx`); sections live in `components/`,
  icons in `components/icons/`, static assets and agent logos in `public/` (`public/logos/`).
- Use TypeScript (`.tsx`/`.ts`) for new code and the `@/` import alias (e.g. `@/components/Section`).
- Wrap new page sections in `components/Section.tsx`; style with Tailwind and add `dark:` variants so both themes work.
- To add an agent to the "Compatibility" list, edit the `agents` array in `components/CompatibilitySection.tsx`
  and put its SVG logo in `public/logos/` (use `imageSrcLight` / `imageSrcDark` for themed variants).

## Testing instructions
- There is no `test` script yet. Verify every change with:
  - `pnpm lint` (ESLint 9 flat config in `eslint.config.mjs`; `next lint` was removed in Next.js 16)
  - `pnpm exec tsc --noEmit` (type-check)
- Check UI changes in the running dev server in both light and dark mode and at mobile width.
- `pages/index.tsx` fetches GitHub contributors in `getStaticProps`; keep it failing soft so the page
  still renders offline or when the GitHub API rate-limits.
- Fix any lint or type errors you introduce before committing. If you add tests, add a `test` script to
  `package.json` and document it here.

## PR instructions
- Title format: `[site] <Title>` for website changes, `[docs] <Title>` for README/AGENTS.md changes.
- Always run `pnpm lint` and `pnpm exec tsc --noEmit` before committing.
- Keep PRs focused; include a screenshot for visual changes.

## Useful commands

| Command                   | Purpose                                                  |
| ------------------------- | -------------------------------------------------------- |
| `pnpm dev`                | Start the Next.js dev server with HMR.                   |
| `pnpm lint`               | Run ESLint checks.                                       |
| `pnpm exec tsc --noEmit`  | Type-check the project.                                  |
| `pnpm build`              | **Production build – do not run during agent sessions.** |
