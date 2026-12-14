#!/bin/bash

set -e

# Installation de WordPress
if [ ! -f "/var/www/html/index.php" ]; then
    cd /tmp
    wget https://wordpress.org/latest.tar.gz
    tar -xzf latest.tar.gz
    mkdir -p /var/www/html
    cp -a wordpress/. /var/www/html/
fi

DATABASE_PASSWORD=$(cat /run/secrets/db_password)

# Création de wp-config.php
if [ ! -f "/var/www/html/wp-config.php" ]; then
    cat > /var/www/html/wp-config.php <<EOF
<?php

define('DB_NAME', '${DATABASE_NAME}');
define('DB_USER', '${DATABASE_USER}');
define('DB_PASSWORD', '${DATABASE_PASSWORD}');
define('DB_HOST', '${DB_HOST}');

\$table_prefix = 'wp_';

require_once ABSPATH . 'wp-settings.php';

EOF
fi

# Installation de WP-CLI
if [ ! -f "/usr/local/bin/wp" ]; then
    wget -O /tmp/wp-cli.phar https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
    chmod +x /tmp/wp-cli.phar
    mv /tmp/wp-cli.phar /usr/local/bin/wp
fi

# Attendre que MariaDB soit disponible
until wp db check --path=/var/www/html --allow-root >/dev/null 2>&1; do
    echo "Waiting for MariaDB..."
    sleep 2
done

# Installation de WordPress et création des utilisateurs
if ! wp core is-installed --path=/var/www/html --allow-root >/dev/null 2>&1; then

    wp core install \
        --path=/var/www/html \
        --url="https://fdedieu.42.fr" \
        --title="Inception" \
        --admin_user="${DATABASE_ADMIN_USER}" \
        --admin_password="$(cat /run/secrets/credentials)" \
        --admin_email="admin@fdedieu.42.fr" \
        --allow-root

    wp user create \
        "${DATABASE_USER}" \
        "fdedieu@fdedieu.42.fr" \
        --user_pass="${DATABASE_PASSWORD}" \
        --role=subscriber \
        --path=/var/www/html \
        --allow-root
fi

# Démarrage de PHP-FPM
exec php-fpm8.2 -F
