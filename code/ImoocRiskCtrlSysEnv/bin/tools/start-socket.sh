#!/bin/bash

./docker-compose-imooc up socket_server
echo -e "\e[32m =========================== \e[0m"
source bin/tools/status.sh socket_server