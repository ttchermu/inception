# User Documentation

This guide is intended for end users and administrators to understand and utilize the Inception stack.

## Services Provided by the Stack
The stack runs three main services encapsulated in Docker containers:
1. **Nginx**: A web server acting as the entry point for all web traffic. It handles SSL/TLS encryption (HTTPS), ensuring secure connections.
2. **WordPress**: The content management system (CMS) where the website is built and managed. It runs PHP processes to render the site.
3. **MariaDB**: The database engine that stores all WordPress settings, posts, users, and site configurations.

## Starting and Stopping the Project

The project is managed via a `Makefile` located at the root of the repository.

- **To start the project**, run:
  ```bash
  make compose
  ```
  *(This command also ensures all necessary data folders exist before launching the Docker containers.)*

- **To stop the project**, run:
  ```bash
  make down
  ```

## Accessing the Website and Administration Panel

- **Website Access**: 
  Open your web browser and navigate to:
  `https://loginlogin.42.fr` (Ensure your `/etc/hosts` file maps this domain to `127.0.0.1` or the IP of your VM).
  *(Note: Since the SSL certificate is self-signed, you will likely get a security warning in your browser. You can safely proceed/accept the risk.)*

- **Administration Panel**: 
  To manage the WordPress site (create posts, change themes), navigate to:
  `https://loginlogin.42.fr/wp-admin`

## Locating and Managing Credentials

Sensitive information is decoupled from the main code.
You can find and manually edit the required passwords inside the following directory:
`./secrets/`

The files involved are:
- `credentials.txt`: E.g., WordPress admin / user passwords.
- `db_passwords.txt`: The database user password.
- `db_root_passwords.txt`: The database root password.

*Note: You should update these files with strong passwords before building the project for the first time.*

## Checking Service Status

To quickly verify that the containers are built, running, and volumes are attached, use the provided make rule:
```bash
make ls
```
This command outputs the current Docker images, running containers (`docker ps -a`), and active volumes. You should see three running containers: `nginx`, `wordpress`, and `mariadb`.