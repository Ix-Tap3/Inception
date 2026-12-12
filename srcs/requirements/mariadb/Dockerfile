FROM	debian:bookworm

RUN		apt-get update -y && \
		apt-get upgrade -y && \
		apt-get install -y mariadb-server

COPY	conf/50-server.cnf /etc/mysql/mariadb.conf.d/server.cnf
COPY	tools/init.sh /usr/local/bin/init.sh

RUN		chmod +x /usr/local/bin/init.sh && \
		mkdir -p /run/mysqld && \
		chown mysql:mysql /run/mysqld

EXPOSE	3306

ENTRYPOINT ["/usr/local/bin/init.sh"]
