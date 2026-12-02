#!/bin/sh
# Runs every tests/test_*.kt as a standalone program (run inside the container).
# A test passes if it exits 0 and fails if it exits non-zero.
status=0
for f in tests/test_*.kt; do
  [ -e "$f" ] || continue
  echo "== $f"
  gradle runTest -PtestClass="$(basename "$f" .kt)" --console=plain --quiet || status=1
done
exit $status
