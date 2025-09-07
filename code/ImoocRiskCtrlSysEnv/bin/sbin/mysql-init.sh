#!/bin/bash

./docker-compose-imooc cp bin/scripts/imooc-RiskEngine-mysql.sql mysql:/
./docker-compose-imooc cp bin/scripts/mysql-list-table.sql mysql:/
./docker-compose-imooc exec -it mysql bash -c "mysql -uroot -p123456 < /imooc-RiskEngine-mysql.sql"
./docker-compose-imooc exec -it mysql bash -c "mysql -uroot -p123456 < /mysql-list-table.sql"