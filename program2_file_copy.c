#include <stdio.h>
#include <stdlib.h>
#include <fcntl.h>
#include <unistd.h>
#include <errno.h>
#include <string.h>

#define BUFFER_SIZE 1024

int main(int argc, char *argv[])
{
    int src_fd, dst_fd;
    ssize_t bytes_read, bytes_written;
    char buffer[BUFFER_SIZE];
    long total = 0;

    if (argc != 3) {
        fprintf(stderr, "Usage: %s <source_file> <destination_file>\n", argv[0]);
        return EXIT_FAILURE;
    }

    /* 1. open() the source file in read-only mode */
    src_fd = open(argv[1], O_RDONLY);
    if (src_fd < 0) {
        fprintf(stderr, "Error: open() failed for '%s': %s\n",
                argv[1], strerror(errno));
        return EXIT_FAILURE;
    }
    printf("Source file opened successfully: %s (fd = %d)\n", argv[1], src_fd);

    /* 2. open() the destination file; create it if it does not exist */
    dst_fd = open(argv[2], O_WRONLY | O_CREAT | O_TRUNC, 0644);
    if (dst_fd < 0) {
        fprintf(stderr, "Error: open() failed for '%s': %s\n",
                argv[2], strerror(errno));
        close(src_fd);
        return EXIT_FAILURE;
    }
    printf("Destination file opened successfully: %s (fd = %d)\n", argv[2], dst_fd);

    /* 3. read() from the source and write() to the destination */
    while ((bytes_read = read(src_fd, buffer, BUFFER_SIZE)) > 0) {
        bytes_written = write(dst_fd, buffer, bytes_read);
        if (bytes_written < 0) {
            fprintf(stderr, "Error: write() failed: %s\n", strerror(errno));
            close(src_fd);
            close(dst_fd);
            return EXIT_FAILURE;
        }
        if (bytes_written != bytes_read) {
            fprintf(stderr, "Error: partial write (%zd of %zd bytes)\n",
                    bytes_written, bytes_read);
            close(src_fd);
            close(dst_fd);
            return EXIT_FAILURE;
        }
        total += bytes_written;
    }
    if (bytes_read < 0) {
        fprintf(stderr, "Error: read() failed: %s\n", strerror(errno));
        close(src_fd);
        close(dst_fd);
        return EXIT_FAILURE;
    }

    /* 4. close() both files and check for errors */
    if (close(src_fd) < 0) {
        fprintf(stderr, "Error: close() failed on '%s': %s\n", argv[1], strerror(errno));
        return EXIT_FAILURE;
    }
    if (close(dst_fd) < 0) {
        fprintf(stderr, "Error: close() failed on '%s': %s\n", argv[2], strerror(errno));
        return EXIT_FAILURE;
    }

    printf("Copy completed: %ld bytes copied from '%s' to '%s'\n",
           total, argv[1], argv[2]);
    return EXIT_SUCCESS;
}
