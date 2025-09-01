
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

fclean:
	docker system prune -a -f
	docker image prune -a -f