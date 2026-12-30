#!/usr/bin/env bash
# ECC PreToolUse equivalent: block destructive command FAMILIES, warn on secrets.
# The command is normalized first (case, whitespace, quotes, escapes, SQL
# comments, flag order/combination) so equivalent spellings cannot bypass it.
set -uo pipefail
input="$*"

# --- normalize -------------------------------------------------------------
norm="$(printf '%s' "$input" \
  | tr '[:upper:]' '[:lower:]' \
  | sed -E 's#/\*[^*]*\*/# #g; s/[[:space:]]+/ /g; s/["'"'"'\\]//g; s/^ //; s/ $//')"
despaced="$(printf '%s' "$norm" | tr -d ' ')"

block() { echo "BLOCKED destructive: $1"; exit 2; }

# --- fork bomb (any spacing) ----------------------------------------------
case "$despaced" in
  *':(){:|:&};:'*|*':(){:|:&}'*) block "fork bomb" ;;
esac

# --- rm: recursive + force (any flag order/combination) on a broad target -
if printf '%s' "$norm" | grep -Eq '(^|[;&|] *)(sudo +)?rm( |$)'; then
  recursive=0; force=0
  printf '%s' "$norm" | grep -Eq '(^| )-[a-z]*r[a-z]*( |$)|--recursive( |$)' && recursive=1
  printf '%s' "$norm" | grep -Eq '(^| )-[a-z]*f[a-z]*( |$)|--force( |$)' && force=1
  if [ "$recursive" = 1 ] && [ "$force" = 1 ]; then
    if printf '%s' "$norm" | grep -Eq -- '--no-preserve-root|(^| )(/|/\*|~|~/\*|\$home|\$\{home\}|\.|\.\.|\*)( |$)|(^| )/(etc|usr|var|boot|root|bin|sbin|lib|opt|srv|sys|proc|dev)(/[^ ]*)?( |$)|(^| )/home(/[^ /]+)?( |$)'; then
      block "recursive forced delete of a broad target"
    fi
  fi
fi

# --- filesystem / device destruction ---------------------------------------
printf '%s' "$norm" | grep -Eq '(^|[;&|] *)(sudo +)?(mkfs(\.[a-z0-9]+)?|wipefs|blkdiscard)( |$)' \
  && block "filesystem format/wipe"
printf '%s' "$norm" | grep -Eq '(^|[;&|] *)(sudo +)?dd( |$).*of=/dev/' \
  && block "dd writing to a device"
printf '%s' "$norm" | grep -Eq '(^|[;&|] *)(sudo +)?shred( |$).*/dev/' \
  && block "shred on a device"
printf '%s' "$norm" | grep -Eq '>[[:space:]]*/dev/(sd|nvme|hd|vd|mmcblk)' \
  && block "redirect onto a raw disk"

# --- find -delete on broad roots -------------------------------------------
printf '%s' "$norm" | grep -Eq '(^|[;&|] *)(sudo +)?find +(/|~|\$home)( |$).*-delete( |$)' \
  && block "find -delete from a broad root"

# --- permission destruction on root ----------------------------------------
printf '%s' "$norm" | grep -Eq '(^|[;&|] *)(sudo +)?(chmod|chown) +(-[a-z]*r[a-z]* |--recursive ).* (/( |$)|/\*)' \
  && block "recursive chmod/chown on root"

# --- power / runlevel --------------------------------------------------------
printf '%s' "$norm" | grep -Eq '(^|[;&|] *)(sudo +)?(shutdown|reboot|poweroff|halt)( |$)|(^|[;&|] *)init +[06]( |$)' \
  && block "power/runlevel change"

# --- pipe remote code into a shell ------------------------------------------
printf '%s' "$norm" | grep -Eq '(curl|wget)( |$).*\| *(sudo )?(ba|z|da)?sh( |$)' \
  && block "piping remote code into a shell"

# --- git force push (lease variant stays allowed) ----------------------------
if printf '%s' "$norm" | grep -Eq '(^|[;&|] *)git +push( |$)'; then
  if printf '%s' "$norm" | grep -Eq -- '--force( |=|$)|(^| )-[a-z]*f[a-z]*( |$)' \
     && ! printf '%s' "$norm" | grep -Eq -- '--force-with-lease'; then
    block "git force push"
  fi
fi

# --- SQL destruction (case/comment normalized above) -------------------------
printf '%s' "$norm" | grep -Eq '\b(drop +(table|database|schema)|truncate +table)\b' \
  && block "SQL drop/truncate"

# --- secret warning (value never printed) ------------------------------------
if printf '%s' "$input" | grep -Eiq '(api[_-]?key|secret|password|token)[[:space:]]*[:=][[:space:]]*[^[:space:]]{8,}'; then
  echo "WARN possible secret in input (value not printed)"; exit 1
fi

echo "OK pre-check"; exit 0
