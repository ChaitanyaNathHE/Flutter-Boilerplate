#!/bin/bash
# Run tests
flutter test test/sample_test.dart
TEST_RESULT=$?
if [ $TEST_RESULT -ne 0 ]; then
  echo "Test cases FAILED!"
  exit 1
else
  echo "All tests PASSED!"
  # Generate reports only if tests pass
  flutter test --machine test/sample_test.dart > test_output.txt
  /root/.pub-cache/bin/tojunit --input test_output.txt --output xunittest-report.xml
  cat xunittest-report.xml
fi