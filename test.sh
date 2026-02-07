#!/bin/bash

# Function to run test
run_test() {
    test_num=$1
    desc=$2
    cmd=$3
    expected=$4

    echo "---------------------------------------------------"
    echo "Running Test $test_num: $desc"
    # Capture output, trimming trailing newlines
    output=$($cmd)
    
    echo "Expected: '$expected'"
    echo "Actual:   '$output'"
    
    if [ "$output" = "$expected" ]; then
        echo "✅ Test $test_num Passed"
    else
        echo "❌ Test $test_num Failed"
    fi
}

echo "Compiling..."
javac HtmlAnalyzer.java HtmlLoader.java HtmlParser.java

if [ $? -ne 0 ]; then
    echo "Compilation failed!"
    exit 1
fi

echo "Compilation successful."

# Test Case 1: Example 1
run_test 1 "http://hiring.axreng.com/internship/example1.html" \
    "java HtmlAnalyzer http://hiring.axreng.com/internship/example1.html" \
    "This is the title."

# Test Case 2: Example 2
# Note: Since exact text might vary by newlines, we check if it contains "Correct result."
echo "---------------------------------------------------"
echo "Running Test 2: http://hiring.axreng.com/internship/example2.html"
output=$(java HtmlAnalyzer http://hiring.axreng.com/internship/example2.html)
echo "Output: '$output'"
if echo "$output" | grep -q "Correct result."; then
     echo "✅ Test 2 Passed (Contains expected phrase)"
else
     echo "❌ Test 2 Failed"
fi

# Test Case 3: Connection Error (Use localhost on high port to force connection refused)
run_test 3 "Connection Error (localhost:9999)" \
    "java HtmlAnalyzer http://localhost:9999" \
    "URL connection error"

# Test Case 4: Malformed HTML
echo "<html><head><title>Unclosed Title</head><body></body></html>" > malformed.html
cwd=$(pwd)
run_test 4 "Local malformed.html" \
    "java HtmlAnalyzer file://$cwd/malformed.html" \
    "malformed HTML"
rm malformed.html

echo "---------------------------------------------------"
echo "All tests completed."
