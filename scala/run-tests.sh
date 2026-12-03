#!/bin/sh
# Runs every tests/test_*.scala as a standalone program (run inside the container).
# A test passes if it exits 0 and fails if it exits non-zero.
status=0
for f in tests/test_*.scala; do
  [ -e "$f" ] || continue
  echo "== $f"
  sbt --batch -error "Test/runMain $(basename "$f" .scala)" || status=1
done
exit $status
