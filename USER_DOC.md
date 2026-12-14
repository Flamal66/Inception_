# Inception - User Documentation

## 1. Purpose

This document explains how to use the Inception application once the project has been installed.

The application is composed of three services:

- **NGINX**: the HTTPS entry point.
- **WordPress**: the website and PHP-FPM application.
- **MariaDB**: the database used by WordPress.

The services communicate through a Docker network. WordPress website files and the database are stored in persistent Docker volumes.

## 2. Prerequisites

The application is designed to run inside the Debian virtual machine used for this project.

The following must be available:

- Docker
- Docker Compose
- The Inception project
- The required local secret files

Do not share or commit the files stored in `srcs/secrets/`.

## 3. Starting the application

From the root of the project, run:

```bash
make
```

The default Make target builds the three Docker images and starts the services in detached mode.

You can also start the application directly with:

```bash
docker compose -f srcs/docker-compose.yml up -d --build
```

To check the status of the services:

```bash
docker compose -f srcs/docker-compose.yml ps
```

The expected services are:

- `nginx`
- `wordpress`
- `mariadb`

## 4. Accessing WordPress

NGINX exposes HTTPS on port `443` inside the VM.

When using the VirtualBox NAT port forwarding configured for this development environment, the website can be reached from the host machine through:

```text
https://localhost:8443
```

The project domain is:

```text
fdedieu.42.fr
```

The HTTPS certificate used by the project is self-signed, so a browser may display a security warning. This is expected for the local development environment.

The WordPress installation page is available at:

```text
https://localhost:8443/wp-admin/install.php
```

## 5. Stopping the application

To stop the services without deleting the Docker volumes:

```bash
make down
```

The persistent database and WordPress data are therefore kept.

## 6. Cleaning the Docker images

To stop the services and remove the three project images:

```bash
make clean
```

This does not intentionally remove the named data volumes.

## 7. Removing the data volumes

The project provides a separate target for removing the two named volumes:

```bash
make rm_volume
```

This removes the persistent database and WordPress data. Use it only when a complete reset of the application data is intended.

## 8. Data persistence

The project uses two named Docker volumes:

- `db_data` for MariaDB data.
- `wordpress_data` for the WordPress website files.

The Docker data root is configured under:

```text
/home/fdedieu/data
```

Deleting the containers does not by itself delete these volumes.

## 9. Basic troubleshooting

### Check running containers

```bash
docker compose -f srcs/docker-compose.yml ps
```

### Check container logs

For example:

```bash
docker logs nginx
docker logs wordpress
docker logs mariadb
```

### Check the Docker network

```bash
docker network inspect srcs_inception
```

### Check the Docker volumes

```bash
docker volume inspect srcs_db_data
docker volume inspect srcs_wordpress_data
```

If a service does not start, check its logs first and verify that the required secrets and configuration files are present.

## 10. Important security note

Passwords and other credentials are stored separately from the Dockerfiles and are excluded from Git.

Do not publish the contents of:

```text
srcs/secrets/
```

Do not place passwords directly in Dockerfiles or commit secret files to the repository.
