#!/bin/bash
# validate-bash.sh — PreToolUse hook for the bash tool.
# Blocks dbt commands that target production (--target prod, --target=prod, -t prod).
INPUT=$(cat)

# Pull tool_input.command out of the JSON payload without depending on jq.
COMMAND=$(printf '%s' "$INPUT" | tr '\n' ' ' | sed -n 's/.*"command"[[:space:]]*:[[:space:]]*"\(\([^"\\]\|\\.\)*\)".*/\1/p')

if printf '%s' "$COMMAND" | grep -Eq '(^|[^[:alnum:]_-])dbt([[:space:]]|$)' &&
   printf '%s' "$COMMAND" | grep -Eq '(--target|-t)([[:space:]]+|=)["'"'"']?prod["'"'"']?([[:space:]]|$)'; then
  echo "Blocked: direct production dbt runs are not allowed. Use the CI/CD pipeline to deploy to prod instead." >&2
  exit 2
fi

exit 0
