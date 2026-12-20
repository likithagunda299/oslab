#!/bin/bash
# Experiment 2 - Program 2: process commands (ps, top, kill, jobs, bg, fg)
# Run: bash program2_processes.sh

# Enable job control so that jobs, bg and fg work inside this script
set -m

# ps - list the processes of the current shell
ps

# top - show one snapshot of the running processes (first 14 lines)
top -b -n 1 | head -n 14

# Start a short sleep process and suspend it, like pressing Ctrl+Z
sleep 3 &
pid=$!
kill -STOP "$pid"
sleep 1
jobs

# bg - resume the stopped job in the background
bg %1
jobs

# fg - bring the background job to the foreground and wait for it to finish
fg %1
jobs

# Start another sleep process in the background
sleep 300 &
jobs

# kill - terminate the background job
kill %1
jobs
