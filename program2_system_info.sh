#!/bin/bash
# Experiment 1 - Program 2: system information commands, redirection and pipes
# Run: bash program2_system_info.sh

# Create and enter the lab working folder
mkdir -p "$HOME/LinuxLab"
cd "$HOME/LinuxLab" || exit 1

# date - display the current date and time
date

# cal - display the calendar of the current month
cal

# who - list the users who are logged in
who

# whoami - display the current user name
whoami

# echo - print text on the screen
echo "Welcome to Operating Systems Lab"

# clear - clear the terminal screen
clear

# echo with > - create marks.txt using output redirection
echo -e "Ravi 78\nSita 92\nKiran 65\nAnu 88\nVijay 54" > marks.txt
cat marks.txt

# wc - count lines and words
wc -l marks.txt
wc -w marks.txt

# sort - sort the file by marks (second column) in numeric order
sort -k2 -n marks.txt

# grep - search for the lines that contain 8
grep "8" marks.txt

# find - find all .txt files in the current folder
find . -name "*.txt"

# > and >> - write and append the output to report.txt
date > report.txt
echo "Operating Systems Lab Record" >> report.txt
cal >> report.txt
cat report.txt

# pipes - send the output of one command to another command
cat marks.txt | sort -k2 -n
ls | grep txt

# history - list the commands used in the shell history
# (run this line in an interactive terminal to see the full list)
history
