#!/bin/bash
# Experiment 1 - Program 1: Linux commands and file system navigation
# Run: bash program1_file_commands.sh

# Create and enter the lab working folder
mkdir -p "$HOME/LinuxLab"
cd "$HOME/LinuxLab" || exit 1

# man - display the manual page of the ls command (first 18 lines)
man ls | head -n 18

# pwd - print the path of the current working directory
pwd

# ls -l - list files and folders with details
ls -l

# mkdir - create a new folder
mkdir Demo

# cd - enter the folder
cd Demo || exit 1

# touch - create empty files
touch file1.txt file2.txt file3.txt
ls -l

# cp - copy a file
cp file1.txt file1_copy.txt

# mv - rename a file
mv file2.txt renamed.txt

# rm - delete a file
rm file3.txt
ls -l

# rm - delete the remaining files of the folder
rm file1.txt file1_copy.txt renamed.txt

# cd .. - go back to the parent folder
cd ..

# rmdir - remove the empty folder
rmdir Demo

# seq and > - create numbers.txt with the numbers 1 to 12
seq 1 12 > numbers.txt

# cat - display the whole file
cat numbers.txt

# more - display the file one screen at a time
more numbers.txt

# head - display the first five lines
head -n 5 numbers.txt

# tail - display the last five lines
tail -n 5 numbers.txt
