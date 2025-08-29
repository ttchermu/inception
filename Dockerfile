FROM 	debian:bookworm

RUN		apt-get update && apt-get upgrade &&\ 
        apt-get install nginx -y && apt-get install vim -y &&\ 
        mkdir -p /etc/nginx/ssl &&\ 
        apt-get install openssl -y &&\ 
        openssl req -x509 -nodes -out /etc/nginx/ssl/inception.crt -keyout /etc/nginx/ssl/inception.key -subj "/C=FR/ST=PACA/L=Nice/O=42/OU=42/CN=ttchermu.42nice.fr/UID=ttchermu" &&\ 
        mkdir -p /var/run/nginx

COPY	conf/nginx.conf /etc/nginx/nginx.conf

RUN     chmod 755 /var/www/html
RUN     chown -R www-data:www-data /var/www/html

CMD :   CMD ["nginx", "-g", "daemon off;"]
