#!/bin/bash
set -e
/usr/bin/mysqldump -u root universe_test > /opt/mysql_backup/"backup-$(date +%F-%H%M%S).sql" && rsync -a /opt/mysql_backup yoda@store:.



