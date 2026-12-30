#!/bin/sh
# Append an owner decision/note as pending; the decision-watch hook verifies execution.
mkdir -p hooks/state
printf -- "- [pending] %s | %s\n" "$(date -u +%FT%TZ)" "$*" >> hooks/state/decisions.md
echo "recorded"
