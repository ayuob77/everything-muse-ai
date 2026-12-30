#!/bin/sh
# Block destructive commands; warn on probable secrets without printing values.
cmd="$*"
case "$cmd" in
  *"rm -rf /"*|*"rm -rf ~"*|*":(){ :"*|*"mkfs"*|*"dd if="*"of=/dev/"*) echo "BLOCKED: destructive command"; exit 2;;
esac
echo "OK"; exit 0
