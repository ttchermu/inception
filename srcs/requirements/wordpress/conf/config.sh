#!/bin/bash

sleep 10

if [ ! -f /var/www/html/wp-login.php ]; then
	cp -r /tmp/wordpress/* /var/www/html/
	chown -R www-data:www-data /var/www/html
fi

if [ ! -f /var/www/html/wp-config.php ]; then

wp config create --allow-root \
--path=/var/www/html \
--dbname=${MYSQL_DATABASE} \
--dbuser=${MYSQL_USER} \
--dbpass=${MYSQL_PASSWORD} \
--dbhost=mariadb:3306

wp core install --allow-root \
--path=/var/www/html \
--url=https://${DOMAIN_NAME} \
--title="Inception" \
--admin_user=${WP_ADMIN_USER} \
--admin_password=${WP_ADMIN_PASSWORD} \
--admin_email=${WP_ADMIN_EMAIL}

chown -R www-data:www-data /var/www/html

fi

exec php-fpm8.2 -F