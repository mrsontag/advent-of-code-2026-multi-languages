#!/usr/bin/env bash
# Runs each language's tests inside its Docker container.
# A language's tests are every <language>/tests/test_*.<ext>; see run-tests.sh in each folder.
# Each test is a standalone program: exit 0 = pass, non-zero = fail.
#
# Usage: ./test.sh              # all languages
#        ./test.sh go rust lua  # specific languages
cd "$(dirname "$0")" || exit 1

langs=("$@")
if [ ${#langs[@]} -eq 0 ]; then
  langs=(java csharp cpp go rust php ruby kotlin swift scala dart lua)
fi

failed=0
for l in "${langs[@]}"; do
  build_log=$(mktemp)
  test_log=$(mktemp)
  # Build separately so build logs don't mix with the test output
  if ! docker compose build --quiet "$l" >"$build_log" 2>&1; then
    echo "FAIL $l (image build failed)"
    sed 's/^/    /' "$build_log" | tail -n 20
    failed=1
  elif docker compose run --rm -T "$l" sh run-tests.sh >"$test_log" 2>&1; then
    echo "PASS $l"
  else
    echo "FAIL $l"
    sed 's/^/    /' "$test_log"   # full output, so the "== tests/test_x" headers are visible
    failed=1
  fi
  rm -f "$build_log" "$test_log"
done
exit $failed
