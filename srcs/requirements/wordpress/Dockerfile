FROM	debian:bookworm

RUN		apt-get update && apt-get upgrade &&\ 
		apt-get install wordpress -y &&\ 
		mkdir -p /etc/wordpress &&\ 
		mkdir -p /var/run/wordpress

COPY	conf/wordpress.conf /etc/wordpress/wordpress.conf

# EXPOSE
