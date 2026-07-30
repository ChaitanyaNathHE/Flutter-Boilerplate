# Run flutter pub get to fetch dependencies
flutter pub get

# Run flutter test in machine-readable format and store the output in a file
flutter test --machine test/widget_test.dart > test_output.txt

# Convert the machine-readable output to JUnit XML format and store it in a file
/root/.pub-cache/bin/tojunit --input test_output.txt --output xunittest-report.xml

# Print the content of the XML file
cat xunittest-report.xml
