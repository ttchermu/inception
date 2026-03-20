FROM	debian:bookworm

RUN		apt-get update -y && apt-get upgrade -y && \ 
		apt-get install -y wget php8.2 php8.2-fpm php8.2-mysql mariadb-client && \ 
		mkdir -p /var/www && \ 
		mkdir -p /run/php

RUN		wget https://fr.wordpress.org/wordpress-6.7-fr_FR.tar.gz -P /tmp && \
		cd /tmp && tar -xzf wordpress-6.7-fr_FR.tar.gz && rm wordpress-6.7-fr_FR.tar.gz

RUN		wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
		chmod +x wp-cli.phar && \
		mv wp-cli.phar /usr/local/bin/wp

COPY	conf/wordpress.conf /etc/php/8.2/fpm/pool.d/www.conf
COPY	conf/config.sh /config.sh
RUN		chmod +x /config.sh

EXPOSE	9000

CMD		["bash", "/config.sh"]