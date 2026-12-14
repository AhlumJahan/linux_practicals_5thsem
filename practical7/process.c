#include <stdio.h>
#include <unistd.h>
#include <sys/wait.h>

int main()
{
    int pid;

    printf("Parent process started.\n");

    pid = fork();

    if (pid < 0)
    {
        printf("Process creation failed.\n");
    }
    else if (pid == 0)
    {
        printf("Child process created.\n");
        printf("Child process is executing ls command:\n");

        execlp("ls", "ls", "-l", NULL);

        printf("This line runs only if execlp fails.\n");
    }
    else
    {
        wait(NULL);
        printf("Child process completed.\n");
        printf("Parent process ended.\n");
    }

    return 0;
}
