
#!/bin/bash

set -e

echo "Running application tests..."

test -s index.html
test -s style.css
test -s script.js

grep -q "Welcome to My Updated Learning Page!" index.htmlgrep -q "welcomeButton" index.html
grep -q "Happy Learning!" script.js

echo "All application tests passed!"
