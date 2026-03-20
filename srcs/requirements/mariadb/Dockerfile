FROM	debian:bookworm

RUN		apt-get update -y && apt-get upgrade -y && \ 
		apt-get install mariadb-server -y && \ 
		mkdir /run/mysqld \
		&& chown -R mysql:mysql /run/mysqld

COPY	conf/50-server.cnf	/etc/mysql/mariadb.conf.d/50-server.cnf
COPY	init_db.sh /init_db.sh
RUN		chmod +x /init_db.sh

EXPOSE	3306

CMD		["sh", "/init_db.sh"]
