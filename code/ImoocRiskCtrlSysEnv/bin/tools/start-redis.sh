#!/bin/bash

export REDIS_CLUSTER_IP=0.0.0.0
./docker-compose-imooc up -d redis
echo -e "\e[32m =========================== \e[0m"
source bin/tools/status.sh redis
echo -e "\n"
echo -e "\e[32m ====稍等 5 秒, 检查Redis是否能连接==== \e[0m"
sleep 5
source bin/tools/redis-check.sh
echo -e "\e[33m ====对于Mac用户, 注意一下是否报 Connection TimeOut 错误==== \e[0m"

