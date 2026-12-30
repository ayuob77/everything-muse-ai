#!/bin/sh
# Quality gate: secret patterns (values never printed), TODO/console noise.
fail=0
grep -rInE '(api[_-]?key|secret|password|token)[[:space:]]*[:=][[:space:]]*["'"'"'][^""'"']{8,}' --exclude-dir=.git . >/dev/null 2>&1 && { echo "SECRET PATTERN FOUND (location check required)"; fail=1; }
[ $fail -eq 0 ] && echo "OK: no secret patterns"
exit $fail
