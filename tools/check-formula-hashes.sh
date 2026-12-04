#!/bin/sh
# Reject placeholder checksums in formulas: all-zero or PLACEHOLDER sha256 values.
set -eu

if [ "$#" -eq 0 ]; then
  echo "Usage: tools/check-formula-hashes.sh Formula/name.rb [...]" >&2
  exit 2
fi

status=0
for formula_file; do
  if [ ! -f "$formula_file" ] || [ ! -r "$formula_file" ]; then
    echo "Formula is not a readable file: $formula_file" >&2
    exit 2
  fi
  # Any sha256 value (source, bottle or per-platform), single or double quoted,
  # outside a comment.
  if grep -nEi "^[^#]*sha256[^#]*[\"'](0{64}|[^\"']*PLACEHOLDER[^\"']*)[\"']" "$formula_file" >&2; then
    echo "$formula_file: placeholder sha256 value; use the real release checksum" >&2
    status=1
  fi
done
exit "$status"
