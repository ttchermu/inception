default:
	@echo "make ..."

install:
	mkdir -p /home/$(USER)/data/
	mkdir -p /home/$(USER)/data/wordpress
	mkdir -p /home/$(USER)/data/mariadb

ls:
	docker image ls
	docker ps -a
	docker volume ls

compose: install
	docker compose -f srcs/docker-compose.yml up -d

down:
	docker compose -f srcs/docker-compose.yml down -v

clean: down
	docker system prune -a -f --volumes
	docker volume rm -f srcs_wordpress

fclean: down
	docker system prune -a -f --volumes
	docker volume rm -f srcs_wordpress
	sudo rm -rf /home/$(USER)/data/

re: fclean compose