FROM 	debian:bookworm

RUN		apt-get update && apt-get upgrade
RUN		apt-get install nginx -y && apt-get install vim -y
RUN		mkdir -p /etc/nginx/ssl
RUN		apt-get install OpenSSL -y
RUN		openssl req -x509 -nodes -out /etc/nginx/ssl/inception.crt -keyout /etc/nginx/ssl/inception.key -subj "/C=FR/ST=PACA/L=Nice/O=42/OU=42/CN=ttchermu.42nice.fr/UID=ttchermu"
RUN		mkdir -p /var/run/nginx

COPY	conf/nginx.conf /etc/nginx/nginx.conf

