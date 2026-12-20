# Operating Systems Lab (oslab)

- **Name:** Likitha Gunda
- **Roll No:** 25MVCSDR0116
- **Year & Semester:** II-II
- **Section:** A
- **Subject:** OPERATING SYSTEMS LAB
- **Department of Data Science, Malla Reddy Technical Campus**

GitHub: https://github.com/likithagunda299/oslab

This repository has the program files for the three practical sessions of the
Operating Systems Lab. All shell scripts use `~/LinuxLab` as their working
folder and create it when it does not exist.

## Experiment 1: Linux Commands and File System Navigation

| File | What it does | Run |
|---|---|---|
| `program1_file_commands.sh` | man, pwd, ls, cd, mkdir, rmdir, touch, cp, mv, rm, cat, more, head, tail | `bash program1_file_commands.sh` |
| `program2_system_info.sh` | date, cal, who, whoami, echo, clear, history, wc, sort, grep, find, `>` and `>>` redirection, pipes | `bash program2_system_info.sh` |

## Experiment 2: File Permissions, Process Commands and Shell Scripting

| File | What it does | Run |
|---|---|---|
| `program1_permissions.sh` | ls -l, chmod (symbolic and octal), chown, umask | `bash program1_permissions.sh` |
| `program2_processes.sh` | ps, top, kill, jobs, bg, fg | `bash program2_processes.sh` |
| `organize.sh` | shell script with variables, conditions and loops that sorts files into folders | `bash organize.sh` |

## Experiment 3: System Calls

| File | What it does | Compile and run |
|---|---|---|
| `program1_fork_exec_wait.c` | fork(), exec(), wait(), getpid(), getppid() | `gcc -Wall program1_fork_exec_wait.c -o program1_fork_exec_wait` then `./program1_fork_exec_wait` |
| `program2_file_copy.c` | copies a file using open(), read(), write(), close() with error handling | `gcc -Wall program2_file_copy.c -o program2_file_copy` then `./program2_file_copy source.txt backup.txt` |

For `program2_file_copy.c` you can try the error cases too:

```bash
./program2_file_copy missing.txt out.txt     # source file does not exist
./program2_file_copy source.txt /root/backup.txt   # no permission for the destination
```
