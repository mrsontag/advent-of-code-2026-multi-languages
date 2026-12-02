#!/bin/sh
# Runs every tests/test_*.swift as a standalone program (run inside the container).
# A test passes if it exits 0 and fails if it exits non-zero.
status=0
for f in tests/test_*.swift; do
  [ -e "$f" ] || continue
  echo "== $f"
  swiftc -o /tmp/test_bin "$f" && /tmp/test_bin || status=1
done
exit $status
