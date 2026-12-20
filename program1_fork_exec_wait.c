#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/wait.h>

int main(void)
{
    pid_t pid;
    int status;

    printf("Parent process started: getpid() = %d\n", getpid());
    printf("Parent: getppid() = %d\n", getppid());

    pid = fork();
    if (pid < 0) {
        perror("fork failed");
        return 1;
    } else if (pid == 0) {
        /* Child process */
        printf("Child process   : getpid() = %d, getppid() = %d\n",
               getpid(), getppid());
        printf("Child: calling exec() to run 'ls -l'\n\n");
        fflush(stdout);
        execl("/bin/ls", "ls", "-l", (char *)NULL);
        perror("exec failed");   /* reached only if exec() fails */
        exit(EXIT_FAILURE);
    } else {
        /* Parent process */
        printf("Parent: fork() returned child PID = %d\n", pid);
        wait(&status);
        printf("\nParent: child process %d finished (exit status %d)\n",
               pid, WEXITSTATUS(status));
        printf("Parent: getpid() = %d, getppid() = %d\n", getpid(), getppid());
    }
    return 0;
}
