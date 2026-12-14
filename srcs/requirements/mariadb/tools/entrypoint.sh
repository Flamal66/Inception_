#!/bin/bash

mkdir -p /run/mysqld
chown mysql:mysql /run/mysqld

if [ ! -d "/var/lib/mysql/mysql" ]; then
	echo "Initialisation de MariaDB..."
	mariadb-install-db --user=mysql --datadir=/var/lib/mysql

	echo "Démarrage temporaire de MariaDB"
	mariadbd --user=mysql &
	MARIADB_PID=$!

	until mariadb-admin ping --silent; do
		sleep 1
	done

	DATABASE_PASSWORD=$(cat /run/secrets/db_password)
	DATABASE_ADMIN_PASSWORD=$(cat /run/secrets/credentials)
	DATABASE_ROOT_PASSWORD=$(cat /run/secrets/db_root_password)

	echo "Création de la base de donnée $DATABASE_NAME"
	mariadb -e "CREATE DATABASE $DATABASE_NAME DEFAULT CHARACTER SET utf8mb4;"

	echo "Creation de l'utilisateur $DATABASE_USER"
	mariadb -e "CREATE USER '$DATABASE_USER'@'%' IDENTIFIED BY '$DATABASE_PASSWORD';"

	echo "Création de l'admin $DATABASE_ADMIN_USER"
	mariadb -e "CREATE USER '$DATABASE_ADMIN_USER'@'%' IDENTIFIED BY '$DATABASE_ADMIN_PASSWORD';"

	echo "Ajout des droits utilisateurs"
	mariadb -e "GRANT ALL ON $DATABASE_NAME.* TO '$DATABASE_USER'@'%';"
	mariadb -e "GRANT ALL ON $DATABASE_NAME.* TO '$DATABASE_ADMIN_USER'@'%';"

	echo "Definition mdp root"
	mariadb -e "ALTER USER 'root'@'localhost' IDENTIFIED BY '$DATABASE_ROOT_PASSWORD';"

	echo "Arrêt du Mariadb temporaire..."
	mariadb-admin -u root -p"$DATABASE_ROOT_PASSWORD" shutdown

	wait "$MARIADB_PID"
fi

echo "Démarrage de MariaDB..."
exec mariadbd --user=mysql

