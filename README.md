*This project has been created as part of the 42 curriculum by ttchemu.*

## Description
This project, Inception, aims to broaden knowledge of system administration by using Docker to set up a small infrastructure. It consists of setting up a complete web server with multiple services running in separate, dedicated containers:
- **Nginx**: A reverse proxy and web server handling HTTPS connections.
- **WordPress**: The main application interface, served via PHP-FPM.
- **MariaDB**: The relational database used to store the WordPress site data.

The goal is to understand how containerization works, write custom Dockerfiles (using an Alpine or Debian base), and link them together using Docker Compose in a secure, automated way.

## Project Design Choices
This section details the use of Docker and various design patterns implemented in this infrastructure.

### Virtual Machines vs Docker
- **Virtual Machines (VMs)** emulate a complete hardware system. They run a full guest operating system on top of a hypervisor, which makes them heavy and resource-intensive, but fully isolated.
- **Docker Containers** share the host operating system's kernel but isolate the application processes. They are much lighter, boot almost instantly, and use significantly fewer resources compared to VMs, while still providing an adequate level of isolation for services.

### Secrets vs Environment Variables
- **Environment Variables** are easily accessible by the application and are commonly used to configure settings in containers (via `.env` files). However, they can be exposed in logs or if the container is inspected.
- **Secrets** (e.g., using Docker Secrets or dedicated secret files like the ones in the `secrets/` directory) provide a more secure way to inject sensitive data such as passwords. They are typically mounted into the container as tmpfs (in-memory) files, reducing the risk of accidental exposure. In this project, passwords are read directly from local files inside `secrets/` to increase security.

### Docker Network vs Host Network
- **Host Network** removes network isolation between the container and the Docker host. The container uses the host's networking namespace directly, meaning ports are exposed straight to the host.
- **Docker Network (Custom Bridge)** provides network isolation. In this project, a custom bridge network named `inception` is used. Containers communicate with each other securely using Docker's internal DNS (e.g., WordPress can reach MariaDB via the `mariadb` hostname). Only the ports explicitly mapped to the host (e.g., 443 for Nginx) are exposed externally.

### Docker Volumes vs Bind Mounts
- **Bind Mounts** map an exact file or directory on the host machine to a directory in the container (e.g., `/home/inceptionvm/data/`). They are dependent on the host's exact filesystem structure.
- **Docker Volumes** are managed fully by Docker and abstracted away from the host's specific filesystem details.
- *Our Implementation*: This project uses **Docker Volumes with a local driver and bind options**. This hybrid approach allows Docker to manage the volume object (`wordpress_data` and `mariadb_data`) while explicitly mapping the storage to `/home/inceptionvm/data/wordpress` and `/home/inceptionvm/data/mariadb`, ensuring data persists systematically on the host machine even if containers are destroyed.

## Instructions
The project uses a `Makefile` to simplify setup and execution.

1. **Setup and Start**:
   To set up directories and launch the containers in detached mode:
   ```bash
   make compose
   ```
2. **Stop Services**:
   To gracefully stop and remove all containers defined in the compose file:
   ```bash
   make down
   ```
3. **Clean Up**:
   To remove all unused containers, networks, images, and the application volumes (keeps host data):
   ```bash
   make clean
   ```

*See `USER_DOC.md` and `DEV_DOC.md` for more complete guides.*

## Resources
**References**:
- [Docker Documentation](https://docs.docker.com/)
- [nginx Documentation](https://nginx.org/en/docs/)
- [WordPress Developer Resources](https://developer.wordpress.org/)
- [MariaDB Knowledge Base](https://mariadb.com/kb/en/)

**Use of AI**:
- Help simplify and clarify technical explanations within the Markdown documentation (`README.md`, `USER_DOC.md`, `DEV_DOC.md`).