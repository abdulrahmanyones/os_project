#!/bin/bash

BASE="$HOME/test_project"
SCRIPTS="$HOME/os_project/scripts"

run_script() {
    if [ -x "$SCRIPTS/$1" ]; then
        "$SCRIPTS/$1"
        echo "Exit status: $?"
    else
        echo "Error: $1 not found or not executable"
    fi
}

safe_delete() {
    read -p "Enter file name inside $BASE/docs to delete: " name
    target="$BASE/docs/$name"
    if [ -z "$name" ]; then
        echo "Error: empty name"
  elif [[ "$name" == */* ]]; then
    echo "Error: only file names inside docs are allowed (no /)"
  elif [[ "$name" == */* ]]; then
    echo "Error: only file names inside docs are allowed (no /)"
    elif [ ! -f "$target" ]; then
        echo "Error: $target does not exist"
    else
        read -p "Delete $target? (yes/no): " answer
        if [ "$answer" = "yes" ]; then
            rm -i "$target" && echo "Deleted"
        else
            echo "Cancelled"
        fi
    fi
}

show_menu() {
    echo "=============================="
    echo "1) File management"
    echo "2) Search and text processing"
    echo "3) Permissions and users"
    echo "4) System information"
    echo "5) Backup"
    echo "6) Safe delete a test file"
    echo "0) Exit"
    echo "=============================="
}

if [ "$1" = "--help" ]; then
    echo "Usage: $0 [--help]"
    exit 0
fi

while true; do
    show_menu
    read -p "Choose an option: " choice
    case "$choice" in
        1) run_script 01_files.sh ;;
        2) run_script 02_search.sh ;;
        3) run_script 03_permissions.sh ;;
        4) run_script 04_sysinfo.sh ;;
        5) run_script "05_backup.sh" ;;
        6) safe_delete ;;
        0) echo "Goodbye"; exit 0 ;;
        *) echo "Invalid option: $choice" ;;
    esac
done

