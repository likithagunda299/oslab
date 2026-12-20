#!/bin/bash
# Experiment 2 - Program 1: file permissions and ownership
# Run: bash program1_permissions.sh

# Create and enter the PermLab folder
mkdir -p "$HOME/LinuxLab/PermLab"
cd "$HOME/LinuxLab/PermLab" || exit 1

# touch - create an empty script file
touch program.sh
ls -l program.sh

# chmod (symbolic) - add execute permission for the owner
chmod u+x program.sh
ls -l program.sh

# chmod (octal) 755 - rwx for owner, r-x for group and others
chmod 755 program.sh
ls -l program.sh

# chmod (octal) 644 - rw- for owner, r-- for group and others
chmod 644 program.sh
ls -l program.sh

# umask - show the current default permission mask
umask

# umask 022 - new files get 666 - 022 = 644 (-rw-r--r--)
umask 022
touch normal.txt
ls -l normal.txt

# umask 077 - new files get 666 - 077 = 600 (-rw-------)
umask 077
touch secret.txt
ls -l secret.txt

# chown - set the owner and group of program.sh to the current user
chown "$(whoami):$(id -gn)" program.sh
ls -l program.sh

# restore the default mask
umask 022
