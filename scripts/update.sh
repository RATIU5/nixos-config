#!/usr/bin/env bash
set -uo pipefail

cd "$(dirname "$0")/.."

failed=()

step() {
  local name="$1"
  shift
  printf '\n\033[1;34m==> %s\033[0m\n' "$name"
  if ! "$@"; then
    failed+=("$name")
  fi
}

have() { command -v "$1" >/dev/null 2>&1; }

step "flake inputs" nix flake update
step "rebuild + switch" nix run .#build-switch

if have brew; then
  step "homebrew update" brew update
  step "homebrew upgrade" brew upgrade
  step "homebrew cleanup" brew cleanup
fi

if have mise; then
  step "mise upgrade" mise upgrade
fi

if have claude; then
  step "claude code" claude update
fi

if have bun; then
  step "bun globals" bun update -g
fi

if have uv; then
  step "uv tools" uv tool upgrade --all
fi

if have rustup; then
  step "rustup" rustup update
fi

printf '\n'
if [ "${#failed[@]}" -gt 0 ]; then
  printf '\033[1;31mFailed:\033[0m %s\n' "${failed[*]}"
  exit 1
fi
printf '\033[1;32mAll updates done.\033[0m\n'
