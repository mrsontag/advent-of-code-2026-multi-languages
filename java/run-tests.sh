#!/bin/sh
# Runs every tests/test_*.java as a standalone program (run inside the container).
# A test passes if it exits 0 and fails if it exits non-zero.
status=0
javac dayOneCode.java
for f in tests/test_*.java; do
  [ -e "$f" ] || continue
  echo "== $f"
  java "$f" || status=1
done
exit $status
