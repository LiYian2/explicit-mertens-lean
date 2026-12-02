#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 || $# -gt 2 || ( $# -eq 2 && $2 != --full ) ]]; then
  echo "Usage: $0 PATH_TO_GOLDBACH_LEAN [--full]" >&2
  exit 2
fi

repo=$(cd -- "$(dirname -- "$0")" && pwd -P)
project=$(cd -- "$1" && pwd -P)
leaf=Taskdb37fed14c3ae7a60e30791f
module="Conjectures.Cuts.$leaf"
rel="Conjectures/Cuts/$leaf"
lib="$project/.lake/build/lib/lean"
checker="$project/.lake/build/bin/checklemma"
mode=${2:-}

if [[ ! -d "$lib/Conjectures/Cuts" ]]; then
  echo "Build the upstream dependencies listed in README.md first." >&2
  exit 1
fi
if [[ $mode == --full && ! -x "$checker" ]]; then
  echo "Build checklemma and ResearchSupport.Defs in the pinned upstream project first." >&2
  exit 1
fi

cd "$repo"
sha256sum -c verification/SHA256SUMS
stage=$(mktemp -d)
trap 'rm -rf -- "$stage"' EXIT
mkdir -p "$stage/Conjectures/Cuts"

# Upstream also contains a proof with this module name. Expose the other
# compiled modules to the checker and reserve this one for the source below.
shopt -s nullglob
for entry in "$lib/Conjectures/"*; do
  if [[ ${entry##*/} != Cuts ]]; then
    ln -s -- "$entry" "$stage/Conjectures/"
  fi
done
for entry in "$lib/Conjectures/Cuts/"*; do
  if [[ ${entry##*/} != "$leaf".* ]]; then
    ln -s -- "$entry" "$stage/Conjectures/Cuts/"
  fi
done

cd "$project"
lake env lean --version
lake env lean --root="$repo" -o "$stage/$rel.olean" "$repo/$rel.lean"
if [[ $mode == --full ]]; then
  check=("$checker" "$module" "$repo/verification/statement.txt" check)
else
  check=(leanchecker --verbose "$module")
fi
lake env sh -c 'export LEAN_PATH="$1${LEAN_PATH:+:$LEAN_PATH}"; shift; exec "$@"' \
  sh "$stage" "${check[@]}"
