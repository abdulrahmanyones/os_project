#!/bin/bash
BASE="$HOME/test_project"

for d in docs images backup; do
  if [ -d "$BASE/$d" ]; then
    echo "$d already exists"
  else
    mkdir -p "$BASE/$d" && echo "$d created"
  fi
done

if [ -f "$BASE/docs/a.txt" ]; then
  echo "a.txt already exists"
else
  echo "Hello" > "$BASE/docs/a.txt"
  echo "a.txt created"
fi

if [ -f "$BASE/docs/b.txt" ]; then
  echo "b.txt already exists"
else
  echo "Test file" > "$BASE/docs/b.txt"
  echo "b.txt created"
fi

cp -n "$BASE/docs/a.txt" "$BASE/backup/"
if [ -f "$BASE/docs/b.txt" ]; then
  mv -n "$BASE/docs/b.txt" "$BASE/images/"
fi

if [ -f "$BASE/images/b.txt" ]; then
  mv -n "$BASE/images/b.txt" "$BASE/images/c.txt"
fi

cd "$BASE"
ls ./docs
ls -R "$BASE"

if [ -f "$BASE/images/c.txt" ]; then
  rm "$BASE/images/c.txt"
  echo "Test file deleted"
fi
