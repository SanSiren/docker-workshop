FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
  nginx-full \
  php8.3-common \
	php8.3-fpm

ENTRYPOINT ["nginx", "-g", "daemon off;"]

