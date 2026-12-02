#!/bin/sh
# Runs every tests/test_*.go as a standalone program (run inside the container).
# A test passes if it exits 0 and fails if it exits non-zero.
status=0
for f in tests/test_*.go; do
  [ -e "$f" ] || continue
  echo "== $f"
  go run "$f" || status=1
done
exit $status
