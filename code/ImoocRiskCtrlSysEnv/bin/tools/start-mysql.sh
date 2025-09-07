#!/bin/bash

chmod 444 config/mysql/mysqld.cnf

./docker-compose-imooc up -d mysql
echo -e "\e[32m =========================== \e[0m"
source bin/tools/status.sh mysql

echo -e "\e[33m ### 等待20秒,列出mysql binlog配置 #### \e[0m"
sleep 20

echo -e "\n"
echo -e "\e[33m ############## 确保 mysql binlog 是开启 ############# \e[0m"

source bin/tools/mysql-binlog-check.sh
