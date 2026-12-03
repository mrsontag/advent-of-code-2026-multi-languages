#!/bin/sh
# Runs every tests/test_*.rs as a standalone program (run inside the container).
# A test passes if it exits 0 and fails if it exits non-zero.
status=0
for f in tests/test_*.rs; do
  [ -e "$f" ] || continue
  echo "== $f"
  rustc --edition 2021 -O -o /tmp/test_bin "$f" && /tmp/test_bin || status=1
done
exit $status
