#!/bin/bash
echo "===== STRUCTURE ====="
tree HomeExpenses -L 3

echo "\n===== CODE ====="
find HomeExpenses -name "*.swift" -exec echo "\n### {} ###\n" \; -exec cat {} \;