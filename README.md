_This project was created as part of the curriculum by fdedieu_

# Description

Inception is a project in which we have to set up a virtual machine with Docker installed. Thanks to Docker, we can split our project into three containers:

    -   A MariaDB container
    -   A WordPress container
    -   An NGINX container

All Docker containers are connected through a Docker Network. **We use Docker Network rather than the host network** because it provides network isolation: each container has its own IP address and works on Linux, macOS, and Windows. It also prevents port conflicts. However, this method results in a slight performance decrease due to the virtualization layer and NAT.

It is our responsibility to create the Docker images using a Dockerfile, create persistent volumes, and write a Makefile capable of creating and launching the containers.

**We use Docker Volumes rather than bind mounts because they provide better portability and performance**. In addition, Docker volumes are directly managed by Docker, whereas bind mounts depend directly on the folder structure of the host machine.

In this project, we also use a **.env** file to store variables that can be shared between the different containers. However, **for security reasons, sensitive variables such as passwords are not stored there**.

## What is Docker?

Docker is a software platform that allows you to create, deploy, and run applications inside containers.

A container is an isolated unit that includes an application and everything it needs to run:

    -   Source code
    -   Libraries
    -   Configuration files
    -   etc.

**The difference between Docker and a virtual machine** is that a Docker container does not include a complete operating system. Instead, it shares the kernel of the host machine.

A Docker image is a fixed template, or blueprint, used to build a container. The container itself is the image when it is running.

## What is NGINX?

NGINX is open-source software used to deliver content over the Internet and manage network traffic. In a Docker architecture, it is often used as the entry point to the infrastructure.

## What is MariaDB?

MariaDB is a database management system derived from MySQL.

## What is WordPress?

WordPress is a free and open-source content management system (CMS) that allows users to create and manage websites without having to write code.

# Instructions

Once the VM has been started, you can connect to it directly from the terminal using the following command:

```Bash
ssh fdedieu@localhost -p 4241
```

Then enter the password.

Once inside the VM, go to the Inception directory using:

```bash
cd Inception/
```

From there, a Makefile provides several commands:

    -   make or make run: creates the images and starts the containers
    -   make down: stops and removes the containers
    -   make clean: stops the containers and removes the images
    -   make rm_volume: removes the volumes

It is also possible to access one of the Docker containers using the following command:

```bash
docker exec -it container_name bash
```

# Resources
The following resources has been used:

*   What is Docker? | GitLab: https://about.gitlab.com/fr-fr/blog/what-is-docker-comprehensive-guide/
*   What is MariaDB? | Everpure: https://www.everpuredata.com/fr/knowledge/what-is-mariadb.html
*   What is WordPress? | OVHcloud: https://www.ovhcloud.com/fr/learn/what-is-wordpress/
*   Writing a Dockerfile | Docker Docs: https://docs.docker.com/get-started/docker-concepts/building-images/writing-a-dockerfile/
*   Docker ENTRYPOINT Explained: Usage, Syntax, and Best Practices | DataCamp: https://www.datacamp.com/fr/tutorial/docker-entrypoint
*   What is NGINX? | OVHcloud: https://www.ovhcloud.com/fr/learn/what-is-nginx/
*   Understanding Dockerfile Environment Variables | LabEx: https://labex.io/fr/tutorials/docker-understanding-and-configuring-dockerfile-environment-variables-413803

**AI Usage Statement:**

AI tools (Large Language Models) were used during this project in strict accordance with the school's guidelines.
No core logic was blindly copied and pasted; all AI-assisted features were thoroughly tested and are fully understood by the author.