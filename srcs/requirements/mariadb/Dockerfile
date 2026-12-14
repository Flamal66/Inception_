FROM debian:bookworm

RUN apt update && apt install -y mariadb-server && \
    rm -rf /var/lib/mysql/*
RUN sed -i 's/^bind-address.*=.*/bind-address = 0.0.0.0/' /etc/mysql/mariadb.conf.d/50-server.cnf

COPY tools/entrypoint.sh /usr/local/bin/entrypoint.sh

CMD ["/usr/local/bin/entrypoint.sh"]
