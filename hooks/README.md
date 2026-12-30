# Hooks — Muse equivalents
Muse hooks are polling watchers that wake an agent on an event, plus documented rules and local scripts. State is local-only; nothing is sent externally; no secrets in state files.
- decision-watch: checks the decision log every 300s; a pending owner decision or small note wakes a verifier that confirms execution with evidence.
- agent-review-watch: finished agent work enters a review queue and wakes an automatic quality/defect/secret review.
- pre-check.sh: blocks destructive commands and warns on probable secrets before dangerous or publishing commands.
- post-check.sh: quality gate after edits — secret scan, TODO/console checks, TypeScript when present.
- learnings: how the owner likes work done, read at start and updated after every correction.
See state/ templates and scripts/ in this folder.
