FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
  vim \
  nginx-full \
  php8.3-common \
	php8.3-fpm

COPY files/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

RUN rm -rf /etc/nginx/sites-enabled/default

RUN mkdir -p /etc/nginx/sites.d
COPY files/conf.d/http.conf /etc/nginx/conf.d/http.conf
COPY files/sites.d/locations.conf /etc/nginx/sites.d/locations.conf

COPY files/pool.d/www.conf /etc/php/8.3/fpm/pool.d/www.conf

COPY files/html/info.php /var/www/html/info.php

COPY files/html/cat-bot /var/www/html/cat-bot

ENTRYPOINT ["/entrypoint.sh"]
