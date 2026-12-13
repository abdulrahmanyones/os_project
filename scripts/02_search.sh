#!/bin/bash

DIR="$HOME/test_project"
REPORT="$HOME/test_project/search_report.txt"

mkdir -p "$DIR/docs"
printf "apple\nbanana\napple\ncherry\nbanana\napple\n" > "$DIR/docs/fruits.txt"
printf "hello world\nlinux is fun\nhello linux\n" > "$DIR/docs/notes.txt"

echo "Text files found:" > "$REPORT"
find "$DIR" -name "*.txt" >> "$REPORT"

echo "Number of txt files:" >> "$REPORT"
find "$DIR" -name "*.txt" | wc -l >> "$REPORT"

echo "Lines containing apple:" >> "$REPORT"
grep "apple" "$DIR/docs/fruits.txt" >> "$REPORT"

echo "Count of apple lines:" >> "$REPORT"
grep -c "apple" "$DIR/docs/fruits.txt" >> "$REPORT"

echo "First 2 lines of fruits.txt:" >> "$REPORT"
head -n 2 "$DIR/docs/fruits.txt" >> "$REPORT"

echo "Last 2 lines of fruits.txt:" >> "$REPORT"
tail -n 2 "$DIR/docs/fruits.txt" >> "$REPORT"

echo "Sorted unique fruits with counts:" >> "$REPORT"
sort "$DIR/docs/fruits.txt" | uniq -c >> "$REPORT"

echo "Word count of notes.txt:" >> "$REPORT"
wc "$DIR/docs/notes.txt" >> "$REPORT"

cat "$REPORT"
