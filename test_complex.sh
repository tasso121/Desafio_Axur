#!/bin/bash

# Port for local server
PORT=8089
PID_FILE="server.pid"

# Function to start python server
start_server() {
    echo "Starting Python HTTP Server on port $PORT..."
    python3 -m http.server $PORT > /dev/null 2>&1 &
    echo $! > $PID_FILE
    sleep 2 # Wait for server to start
}

# Function to stop python server
stop_server() {
    if [ -f $PID_FILE ]; then
        pid=$(cat $PID_FILE)
        echo "Stopping server (PID $pid)..."
        kill $pid
        rm $PID_FILE
    fi
}

# Ensure cleanup on exit
trap stop_server EXIT

# Compile
echo "Compiling..."
javac HtmlAnalyzer.java HtmlLoader.java HtmlParser.java

if [ $? -ne 0 ]; then
    echo "Compilation failed!"
    exit 1
fi

start_server

echo "---------------------------------------------------"
echo "Running Complex Test: http://localhost:$PORT/complex_payload.html"
echo "Payload content (preview):"
head -n 10 complex_payload.html
echo "..."
echo "---------------------------------------------------"

output=$(java HtmlAnalyzer http://localhost:$PORT/complex_payload.html)
expected="This is deeply nested text at Level 9!"

echo "Output: '$output'"
echo "Expected: '$expected'"

if [ "$output" = "$expected" ]; then
    echo "✅ Complex Test Passed"
else
    echo "❌ Complex Test Failed"
fi

echo "---------------------------------------------------"
