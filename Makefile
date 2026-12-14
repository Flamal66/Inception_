run:
	docker compose -f srcs/docker-compose.yml up -d --build

down:
	docker compose -f srcs/docker-compose.yml down


clean: down
	docker rmi mariadb:inception wordpress:inception nginx:inception

rm_volume:
	docker volume rm srcs_db_data srcs_wordpress_data

