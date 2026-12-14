#!/bin/bash

mkdir -p /etc/nginx/ssl
openssl req -x509 -newkey rsa:2048 -nodes \
	-keyout /etc/nginx/ssl/inception.key \
	-out /etc/nginx/ssl/inception.crt \
	-days 365 \
	-subj "/CN=fdedieu.42.fr"

exec nginx -g 'daemon off;'
