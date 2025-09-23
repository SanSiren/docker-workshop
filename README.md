# Codedex Community Open Mic - Docker Basics
![Docker Logo Small](https://raw.githubusercontent.com/SanSiren/docker-workshop/refs/heads/main/docker-logo-small.png)

## 1. Short introduction
Docker is a technology that lets you run applications inside a container on a minified OS without having the possibility to fall back into the host machine the container runs in.  
It also lets you publish and use pre-built images to run applications from, for example from the official docker hub (https://hub.docker.com/).  

Being able to separate the application from your host in this way on the one hand makes it easy to try out new applications and see if they're useful, it adds security because an attacker that is inside your container can't just find their way into the host system and if the application is written in such a way it adds an easy way to scale your application up and down.

## 2. Basic run commands
This is an overview of the commands we will use:
* Build Image
  ```
  docker build -t codedex .
  ```
* Delete local image
  ```
  docker image rm codedex
  ```
* run local image interactively
  ```
  docker run -it --name codedex codedex
  ```
* run local image in the background
  ```
  docker run -d --name codedex codedex
  ```
* run local image with exposed port
  ```
  docker run -d -p 81:80 --name codedex codedex
  ```
* connect to running container
  ```
  docker exec -it codedex /bin/bash
  ```
* kill running container
  ```
  docker kill codedex
  ```
* remove non-running container
  ```
  docker rm codedex
  ```
* show logs of running container
  ```
  docker logs -f codedex
  ```

## 3. Build and run your own image
We will build a small image with NginX webserver and PHP installed and add a small web-app into it.  
We will gradually add more and more into the docker image until we have a running application.

! Please note, this is not fit to be used productively anywhere !
---

## useful links
* https://www.docker.com/
* https://hub.docker.com/
