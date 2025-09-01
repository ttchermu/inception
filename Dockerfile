FROM	debian:bookworm

RUN		apt-get update && apt-get upgrade &&\ 
		apt-get install vim -y

# CMD		["tout"]
