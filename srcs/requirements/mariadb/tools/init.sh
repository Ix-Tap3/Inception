#!usr/bin/env bash

set -e;

if [ ! -d "/var/lib/mysql/${SQL_DATABASE}" ]; then
	service mariadb start

	until mysqladmin ping --silent; do
		sleep 2
	done

	mysql -u root <<EOF

CREATE DATABASE IF NOT EXISTS \`${SQL_DATABASE}\`;
CREATE USER IF NOT EXISTS \`${SQL_USER}\`@'localhost' IDENTIFIED BY '${SQL_PASSWORD}';
GRANT ALL PRIVILEGES ON \`${SQL_DATABASE}\`.* TO \`${SQL_USER}\`@'%' IDENTIFIED BY '${SQL_PASSWORD}';
ALTER USER 'root'@'localhost' IDENTIFIED BY '${SQL_ROOT_PASSWORD}';
FLUSH PRIVILEGES;
EOF

	mysqladmin -u root -p"${SQL_ROOT_PASSWORD}" shutdown
fi

exec mysqld_safe
