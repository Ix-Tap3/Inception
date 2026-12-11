FROM	debian:bookworm

RUN		apt-get update && \
		apt-get upgrade -y && \
		apt-get install nginx -y && \
		apt-get install openssl -y

RUN		mkdir -p /etc/nginx/ssl && \
		openssl req -x509 -nodes -out /etc/nginx/ssl/inception.crt \
		-keyout /etc/nginx/ssl/inception.key \
		-subj "/C=FR/ST=NAQ/L=Angouleme/O=42/OU=42/CN=pcaplat.42.fr/UID=pcaplat"

RUN		mkdir -p /var/run/nginx && \
		chmod 755 /var/www/html/ && \
		chown -R www-data:www-data /var/www/html

COPY	conf/nginx.conf	/etc/nginx/sites-enabled/default.conf

CMD		[ "nginx", "-g", "daemon off;" ]
