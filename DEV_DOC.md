# Developer Documentation

This document explains the internal setup, operations, and architectures needed to maintain and develop the Inception project.

## Setting Up the Environment from Scratch

### 1. Prerequisites
Ensure the host machine (VM or local environment) has the following installed:
- `docker`
- `docker-compose` (or `docker compose` plugin)
- `make`
- A configured `/etc/hosts` file mapping `loginlogin.42.fr` to the local loopback (`127.0.0.1`).

### 2. Configuration Files & Secrets
- **Environment File**: A `.env` file must be present inside the `srcs/` directory containing necessary environment variables used by `docker-compose.yml`.
- **Secrets**: Passwords must be populated in the `secrets/` directory (`credentials.txt`, `db_passwords.txt`, `db_root_passwords.txt`) before building.

### 3. Data Folders
For persistent storage, explicit host paths are required.
Running `make install` (which is automated via `make compose`) will create:
- `/home/inceptionvm/data/wordpress`
- `/home/inceptionvm/data/mariadb`

## Building and Launching the Project

Navigate to the root directory where the `Makefile` is located.

1. **Build and Run**:
   ```bash
   make compose
   ```
   This executes `docker compose -f srcs/docker-compose.yml up -d`, building the custom images for Nginx, WordPress, and MariaDB based on the Dockerfiles in `srcs/requirements/`, and starting the services.

2. **Full Teardown and Rebuild**:
   If changes are made to Dockerfiles or configuration scripts and you want a completely fresh environment:
   ```bash
   make re
   ```
   *(Warning: This will invoke `fclean` which deletes EVERYTHING, including the data folders under `/home/inceptionvm/data/` if run as `sudo rm -rf`.)*

## Managing Containers and Volumes

The `Makefile` wraps standard Docker commands for quick management:

- **View Status (`make ls`)**:
  Lists all images, containers (running and exited), and volumes.
  
- **Stop Containers (`make down`)**:
  Brings down the compose stack and removes the containers. Volume persistence on the host is kept intact.

- **System Cleanup (`make clean`)**:
  Runs `docker system prune -a -f --volumes` and explicitly removes the `srcs_wordpress` volume from Docker's internal registry. It **does not** delete the host data folder. Use this if Docker is acting clunky or disk space is low.

- **Total Factory Reset (`make fclean`)**:
  Executes `clean`, but additionally forcefully deletes the local persistent directories (`/home/inceptionvm/data/`). **All database and website progress will be lost.**

## Project Data Storage and Persistence

Data is persisted on the host machine to survive container restarts and rebuilds.

This is achieved using Docker volumes constructed with a local driver and bind options in `docker-compose.yml`:
```yaml
volumes:
  wordpress_data:
    driver: local
    driver_opts:
      type: "none"
      o: "bind"
      device: "/home/inceptionvm/data/wordpress"
```

- **Database Files**: Persistent storage for MariaDB is kept at `/home/inceptionvm/data/mariadb` and mounted to `/var/lib/mysql` inside the `mariadb` container.
- **Website Files**: WordPress core files and user uploads are kept at `/home/inceptionvm/data/wordpress` and mounted to `/var/www/html` in both the `wordpress` and `nginx` containers.