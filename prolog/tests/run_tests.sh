#!/bin/sh
cd "$(dirname "$0")/.."
for f in tests/test_*.pl; do
  echo "### $f"
  swipl -q -g "set_test_options([format(log)]), run_tests" -t halt "$f"
done 2>&1 | tee tests/results.txt
