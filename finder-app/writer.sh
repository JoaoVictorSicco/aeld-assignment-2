#!/bin/sh

if [ $# -lt 2 ]; then
  echo "Error: missing arguments. Usage: $0 <writefile> <writestr>"
  exit 1
fi

writefile=$1
writestr=$2

mkdir -p "$(dirname "$writefile")" && echo "$writestr" >"$writefile"

if [ $? -ne 0 ]; then
  echo "Error: could not create or write to $writefile"
  exit 1
fi
