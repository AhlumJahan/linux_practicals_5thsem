#include <stdio.h>
#include <fcntl.h>
#include <unistd.h>

int main()
{
    int fd;
    char message[] = "Hello! This is a Linux file system call practical.";
    char buffer[100];

    // Open or create a file for writing
    fd = open("sample.txt", O_WRONLY | O_CREAT | O_TRUNC, 0644);

    if (fd < 0)
    {
        printf("Error opening file.\n");
        return 1;
    }

    // Write data into the file
    write(fd, message, sizeof(message) - 1);

    // Close the file
    close(fd);

    // Open the file for reading
    fd = open("sample.txt", O_RDONLY);

    if (fd < 0)
    {
        printf("Error opening file for reading.\n");
        return 1;
    }

    // Read data from the file
    int bytes = read(fd, buffer, sizeof(buffer) - 1);

    if (bytes < 0)
    {
        printf("Error reading file.\n");
        close(fd);
        return 1;
    }

    buffer[bytes] = '\0';

    printf("Data read from file: %s\n", buffer);

    // Close the file
    close(fd);

    return 0;
}
