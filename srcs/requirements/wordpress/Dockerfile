FROM debian:bookworm

RUN apt update && apt install -y php-fpm php8.2-mysql php-cli wget mariadb-client

COPY tools/entrypoint.sh /usr/local/bin/entrypoint.sh
COPY tools/www.conf /etc/php/8.2/fpm/pool.d/www.conf

RUN chmod +x /usr/local/bin/entrypoint.sh

CMD ["/usr/local/bin/entrypoint.sh"]
