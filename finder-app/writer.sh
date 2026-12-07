#!/bin/sh

if [ $# -lt 2 ]; then
    echo "Error: Two arguments are required."
    exit 1
fi

writefile="$1"
writestr="$2"
writedir=$(dirname "$writefile")

if ! mkdir -p "$writedir"; then
    echo "Error: Could not create directory."
    exit 1
fi

if ! echo "$writestr" > "$writefile"; then
    echo "Error: Could not create file."
    exit 1
fi