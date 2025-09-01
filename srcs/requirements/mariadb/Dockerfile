FROM	debian:bookworm

RUN		apt-get update && apt-get upgrade &&\ 
		apt-get install mariadb-server -y &&\ 
		mkdir -p /etc/mariadb &&\ 
		mkdir -p /var/run/mariadb

COPY	conf/mariadb.conf /etc/mariadb/mariadb.conf

# EXPOSE

CMD		["mysqld_safe"]
