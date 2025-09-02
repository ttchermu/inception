
default:
	@echo "make ..."

start:
	docker build srcs/requirements/nginx -t nginx
	docker build srcs/requirements/mariadb -t mariadb
	docker build srcs/requirements/wordpress -t wordpress
	docker run nginx
	docker run mariadb
	docker run wordpress

ls:
	docker image ls
	docker ps -a
	docker volume ls

compose:
	docker compose -f srcs/docker-compose.yml up -d

down:
	docker compose -f srcs/docker-compose.yml down

fclean: down
	docker system prune -a -f --volumes
	docker volume rm -f srcs_wordpress
