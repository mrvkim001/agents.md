#!/usr/bin/env bash
# PreToolUse guard for this repo (see AGENTS.md):
#  - blocks production builds in agent sessions
#  - blocks hand edits to lockfiles
input=$(cat)
tool=$(printf '%s' "$input" | jq -r '.tool_name // empty')

if [ "$tool" = "Bash" ]; then
  cmd=$(printf '%s' "$input" | jq -r '.tool_input.command // empty')
  if printf '%s' "$cmd" | grep -Eq '(^|[;&|[:space:]])((npm|pnpm|yarn|bun)( run)? build|(npx |pnpm exec |pnpm dlx )?next build)([[:space:]]|$)'; then
    echo "Blocked by AGENTS.md: don't run the production build in an agent session. Use 'pnpm dev', 'pnpm lint' or 'pnpm exec tsc --noEmit'." >&2
    exit 2
  fi
fi

if [ "$tool" = "Edit" ] || [ "$tool" = "Write" ] || [ "$tool" = "MultiEdit" ]; then
  path=$(printf '%s' "$input" | jq -r '.tool_input.file_path // empty')
  case "$path" in
    *pnpm-lock.yaml|*package-lock.json|*yarn.lock)
      echo "Blocked: lockfiles are generated. Change package.json and run pnpm install instead." >&2
      exit 2 ;;
  esac
fi
exit 0
