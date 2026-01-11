#include <unistd.h>
#include <netinet/in.h>
#include <stdlib.h>

int main() {

  int server_fd = socket(AF_INET, SOCK_STREAM, 0); // domain: IPv4, type: TCP, protocol: default

  if (server_fd < 0) {
    write(2, "socketerr\n", 11);
    return 1;
  }

  int opt = 1;
  setsockopt(server_fd, SOL_SOCKET, SO_REUSEADDR, &opt, sizeof(opt));

  struct sockaddr_in server_addr;
  server_addr.sin_family = AF_INET;
  server_addr.sin_addr.s_addr = INADDR_ANY;
  server_addr.sin_port = htons(8080);

  if (bind(server_fd, (struct sockaddr *)&server_addr, sizeof(server_addr)) < 0) {
    write(2,"binderr\n", 8);
    return 1;
  }

  if (listen(server_fd, 3) < 0) {
    write(2, "listenerr\n", 10);
    return 1;
  }

  while (1) {
    struct sockaddr_in client_addr;
    socklen_t client_addr_len = sizeof(client_addr);
    int client_fd = accept(server_fd, (struct sockaddr *)&client_addr, &client_addr_len);

    if (client_fd < 0) {
      write(2, "accepterr\n", 10);
      continue;
    }

    char buf[1024];
    int bytes_read = recv(client_fd, buf, 1024, 0);
    if (bytes_read > 0) {
      write(1, buf, bytes_read); // Print received data to stdout
    }

    const char *hello = "HTTP/1.1 200 OK\r\n\r\nHello from server!";
    send(client_fd, hello, 37, 0);

    close(client_fd);
  }
}