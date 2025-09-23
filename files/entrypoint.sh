#!/bin/bash

set -e

php-fpm8.3 &
nginx -g 'daemon off;'
