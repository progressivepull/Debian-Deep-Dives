# Installing Docker Engine and Docker Compose on Debian 12 or Debian 13

It will:
- Install required dependencies.
- Add the official Docker APT repository.
- Install Docker Engine, Docker CLI, and containerd.
- Install the Docker Compose V2 plugin.
- Enable and start the Docker service.
- Add user john to the docker group.
- Verify Docker and Docker Compose installations.

1. Run the script
```bash
chmod +x install-docker-compose.sh
sudo ./install-docker-compose.sh
```


2. Verify installation
After logging out and logging back in:
```bash
docker --version
docker compose version
docker ps
docker run hello-world
```

# Docker Commands Cheat Sheet

## 1. Docker Version and System Information

```bash
# Docker version
docker --version

# Docker client and server information
docker version

# Docker system information
docker info

# Check Docker service status (Debian)
sudo systemctl status docker

# Start Docker
sudo systemctl start docker

# Stop Docker
sudo systemctl stop docker

# Restart Docker
sudo systemctl restart docker
```

## 2. Docker Images

```bash
# List downloaded images
docker images

# Download an image
docker pull nginx

# Download Ubuntu
docker pull ubuntu:latest

# Build an image
docker build -t my-app:1.0 .

# Remove an image
docker rmi nginx

# Remove unused images
docker image prune

# Tag an image
docker tag my-app:1.0 username/my-app:1.0

# Push image to Docker Hub
docker push username/my-app:1.0

```

## 3. Docker Containers

```bash
# Run a container
docker run hello-world

# Run container interactively
docker run -it ubuntu bash

# Run container in background
docker run -d nginx

# Run container with a name
docker run -d --name my-nginx nginx

# Run container and expose port 8080
docker run -d -p 8080:80 nginx

# List running containers
docker ps

# List all containers
docker ps -a

# Stop container
docker stop my-nginx

# Start container
docker start my-nginx

# Restart container
docker restart my-nginx

# Remove container
docker rm my-nginx

# Remove running container
docker rm -f my-nginx
```

## 4. Container Logs and Troubleshooting
```bash
# View container logs
docker logs my-nginx

# Follow logs in real time
docker logs -f my-nginx

# Show last 100 log lines
docker logs --tail 100 my-nginx

# Execute command inside container
docker exec -it my-nginx bash

# Execute shell (Alpine container)
docker exec -it my-nginx sh

# Inspect container
docker inspect my-nginx

# Show container resource usage
docker stats

# Show running processes inside container
docker top my-nginx
```

## 5. Docker Compose
```bash
# Check Compose version
docker compose version

# Start services
docker compose up

# Start services in background
docker compose up -d

# Build images and start services
docker compose up --build -d

# Stop services
docker compose stop

# Start stopped services
docker compose start

# Restart services
docker compose restart

# Stop and remove containers and networks
docker compose down

# Remove containers, networks, and named volumes
docker compose down -v

# List Compose services
docker compose ps

# View Compose logs
docker compose logs

# Follow logs
docker compose logs -f

# Build images
docker compose build

# Pull images
docker compose pull
```

## 6. Docker Networks
```bash
# List networks
docker network ls

# Create network
docker network create my-network

# Inspect network
docker network inspect my-network

# Connect container to network
docker network connect my-network my-nginx

# Disconnect container
docker network disconnect my-network my-nginx

# Remove network
docker network rm my-network

# Remove unused networks
docker network prune
```


## 7. Docker Volumes
```bash
# List volumes
docker volume ls

# Create volume
docker volume create my-volume

# Inspect volume
docker volume inspect my-volume

# Mount volume into container
docker run -d \
  --name my-nginx \
  -v my-volume:/data \
  nginx

# Remove volume
docker volume rm my-volume

# Remove unused volumes
docker volume prune
```

## 8. Docker Cleanup
```bash
# Remove stopped containers
docker container prune

# Remove unused images
docker image prune

# Remove unused networks
docker network prune

# Remove unused volumes
docker volume prune

# Remove unused Docker resources
docker system prune

# Remove unused resources including unused images
docker system prune -a

# Display Docker disk usage
docker system df
```

docker system prune -a --volumes can delete unused images and volumes containing persistent data. Check carefully before running it.

## 9. Docker Hub
```bash
# Login to Docker Hub
docker login

# Logout
docker logout

# Pull image
docker pull username/my-app:1.0

# Tag image for Docker Hub
docker tag my-app:1.0 username/my-app:1.0

# Push image
docker push username/my-app:1.0
```
## 10. Dockerfile Commands
| Instruction	| Purpose                     |
|---------------|-----------------------------|
| FROM	        | Specify base image          |
| WORKDIR	    | Set working directory       |
| COPY	        | Copy files into image       |
| ADD	        | Add files or URLs           |
| RUN	        | Execute build commands      |
| ENV	        | Set environment variables   |
| EXPOSE	    | Document container port     |
| CMD	        | Default command             |
| ENTRYPOINT	| Configure main executable   |
| USER	        | Set container user          |
| VOLUME	    | Define mount point          |



## Example Dockerfile:
```bash
FROM node:22

WORKDIR /app

COPY package*.json ./

RUN npm install

COPY . .

EXPOSE 3000

CMD ["npm", "start"]
```

## 11. Docker Compose Example
```bash
services:
  web:
    image: nginx:latest
    container_name: my-nginx
    ports:
      - "8080:80"
    restart: unless-stopped
```


Start it:
```bash
docker compose up -d
```

Open in browser:
```bash
http://localhost:8080
```

Stop it:
```bash
docker compose down
```

## 12. Docker Command Workflow
```bash

# 1. Build image
docker build -t my-app:1.0 .

# 2. Run container
docker run -d -p 8080:80 --name my-app my-app:1.0

# 3. Check container
docker ps

# 4. View logs
docker logs my-app

# 5. Stop container
docker stop my-app

# 6. Remove container
docker rm my-app

# 7. Push image to Docker Hub
docker tag my-app:1.0 progressivepull/my-app:1.0
docker push progressivepull/my-app:1.0

```

# [README](./../../README.md)
