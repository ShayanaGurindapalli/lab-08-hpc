#!/bin/bash
set -euo pipefail

BUCKET="$1"
DIRECTORY="$2"

mkdir -p "$DIRECTORY"

aws s3 cp "s3://$BUCKET/" "$DIRECTORY" \
	--recursive \
	--exclude "*" \
	--include "*.txt"

ABS_PATH="$(realpath "$DIRECTORY")"

echo "File path" > book_list.txt

find "$ABS_PATH" -name "*.txt" | sort >> book_list.txt

echo "Wrote $(tail -n +2 book_list.txt | wc -l) book files to book_list.txt"

