---
name: add-compatible-agent
description: Add a coding agent/tool to the "Compatibility" logo list on the agents.md website (components/CompatibilitySection.tsx + public/logos). Use when asked to add, rename or update an agent that supports AGENTS.md.
argument-hint: "<agent name> <url> [vendor]"
---

# Add an agent to the Compatibility section

Arguments: `$ARGUMENTS` (name, URL, optional vendor shown as "from").

1. Open `components/CompatibilitySection.tsx` and read the `agents: AgentEntry[]` array.
   Make sure the agent is not already listed (search case-insensitively).
2. Add the logo to `public/logos/`:
   - Prefer SVG, lowercase kebab-case file name: `public/logos/<slug>.svg`.
   - If the mark only works on one background, add `<slug>-light.svg` and `<slug>-dark.svg`.
   - Do not invent or redraw a company's logo. If the user did not supply one, ask for it
     (or the official press-kit URL) instead of guessing.
3. Append an entry in the same style as its neighbours:
   ```ts
   {
     name: "Agent Name",
     url: "https://link-to-docs-that-mention-AGENTS.md",
     from: "Vendor",            // optional
     imageSrc: "/logos/slug.svg",
     // or imageSrcLight / imageSrcDark for themed variants
   },
   ```
   Prefer a URL that documents the agent's AGENTS.md support over a plain homepage.
4. Verify: `pnpm lint` and `pnpm exec tsc --noEmit`. Check visually with the dev server
   (`pnpm dev`) if one is running. Never run `pnpm build`.
