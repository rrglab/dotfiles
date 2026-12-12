#!/bin/sh
set -eu
command -v git >/dev/null 2>&1 || exit 0
for pair in 'fetch.prune true' 'pull.ff only' 'init.defaultBranch main'; do
  set -- $pair
  git config --global --get "$1" >/dev/null 2>&1 || git config --global "$1" "$2"
done
