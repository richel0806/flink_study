#!/bin/bash

./docker-compose-imooc exec mysql mysql -uroot -p123456 -e "SHOW VARIABLES LIKE 'log_bin'"
./docker-compose-imooc exec mysql mysql -uroot -p123456 -e "show global variables like 'binlog_format'"
./docker-compose-imooc exec mysql mysql -uroot -p123456 -e "show variables like '%ssl'"