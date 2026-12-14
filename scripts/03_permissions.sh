#!/bin/bash

TESTDIR="$HOME/test_project/perm_test"
mkdir -p "$TESTDIR"

echo "secret data" > "$TESTDIR/file.txt"
mkdir -p "$TESTDIR/folder"

echo "Initial permissions:"
ls -l "$TESTDIR"

chmod 644 "$TESTDIR/file.txt"
echo "After chmod 644 (owner rw, group r, others r):"
ls -l "$TESTDIR/file.txt"

chmod 600 "$TESTDIR/file.txt"
echo "After chmod 600 (owner rw only):"
ls -l "$TESTDIR/file.txt"

chmod 755 "$TESTDIR/folder"
echo "After chmod 755 on folder (owner rwx, group rx, others rx):"
ls -ld "$TESTDIR/folder"

chmod u+x "$TESTDIR/file.txt"
echo "After chmod u+x (add execute for owner):"
ls -l "$TESTDIR/file.txt"

chmod go-r "$TESTDIR/file.txt"
echo "After chmod go-r (remove read from group and others):"
ls -l "$TESTDIR/file.txt"

echo "Current user:"
whoami
echo "User id and groups:"
id
echo "Groups of current user:"
groups
echo "First 3 lines of /etc/passwd:"
head -n 3 /etc/passwd
echo "First 3 lines of /etc/group:"
head -n 3 /etc/group


# --- Basic group administration on a TEST group only ---
GRP="testgrp_demo"
echo "Group administration demo (needs sudo):"
if getent group "$GRP" > /dev/null; then
  echo "Group $GRP already exists"
else
  sudo groupadd "$GRP" && echo "Group $GRP created"
fi
sudo usermod -aG "$GRP" "$USER" && echo "Added $USER to $GRP"
getent group "$GRP"
sudo gpasswd -d "$USER" "$GRP"
sudo groupdel "$GRP" && echo "Group $GRP deleted"

# --- Basic group administration on a TEST group only ---
GRP="testgrp_demo"

echo "Group administration demo (needs sudo):"

if getent group "$GRP" > /dev/null; then
  echo "Group $GRP already exists"
else
  sudo groupadd "$GRP" && echo "Group $GRP created"
fi

sudo usermod -aG "$GRP" "$USER" && echo "Added $USER to $GRP"
getent group "$GRP"
sudo gpasswd -d "$USER" "$GRP"
sudo groupdel "$GRP" && echo "Group $GRP deleted"
