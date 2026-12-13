#!/bin/bash

BASE="$HOME/test_project"

mkdir -p "$BASE/docs" "$BASE/images" "$BASE/backup"
echo "Directories created"

if [ -f "$BASE/docs/a.txt" ]; then
    echo "a.txt already exists"
else
    echo "Hello" > "$BASE/docs/a.txt"
    echo "a.txt created"
fi
echo "Test file" > "$BASE/docs/b.txt"

cp "$BASE/docs/a.txt" "$BASE/backup/"
mv "$BASE/docs/b.txt" "$BASE/images/"
mv "$BASE/images/b.txt" "$BASE/images/c.txt"

cd "$BASE"
ls ./docs

ls -R "$BASE"

rm "$BASE/images/c.txt"
echo "Test file deleted"

