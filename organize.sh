#!/bin/bash
# organize.sh - Automates file management using variables, conditions and loops

WORK_DIR="$HOME/LinuxLab/FileManager"

# Create the working folder if it does not exist
if [ ! -d "$WORK_DIR" ]; then
    mkdir -p "$WORK_DIR"
fi
cd "$WORK_DIR" || exit 1

# Create sample files only when the folder is empty
if [ -z "$(ls -A .)" ]; then
    touch notes.txt report.txt photo.jpg logo.png marks.csv
fi

echo "Organizing files in $WORK_DIR"
echo "----------------------------------------"

count=0
for file in *; do
    if [ -f "$file" ]; then
        case "$file" in
            *.txt) folder="Documents" ;;
            *.jpg|*.png) folder="Images" ;;
            *.csv) folder="Data" ;;
            *) folder="Others" ;;
        esac
        if [ ! -d "$folder" ]; then
            mkdir "$folder"
            echo "Created folder: $folder"
        fi
        mv "$file" "$folder/"
        echo "Moved $file -> $folder/"
        count=$((count + 1))
    fi
done

echo "----------------------------------------"
echo "Total files organized: $count"
echo "Folders after organizing:"
ls -d */
