#!/bin/bash

## 清空数据

echo -e "\e[33m ## 删除 flume-to-kafka 进程 ## \e[0m"
if [ -f "volumes/flume/flume-to-kafka.pid" ];then
    kill -9 `cat volumes/flume/flume-to-kafka.pid`
fi

echo -e "\e[33m ## 删除 flume-to-kafka-test 进程 ## \e[0m"
if [ -f "volumes/flume/flume-to-kafka-test.pid" ];then
    kill -9 `cat volumes/flume/flume-to-kafka-test.pid`
fi

if [ "$(docker ps -a -q | wc -l)" != "0" ];then
    docker stop `docker ps -a -q`
    docker rm `docker ps -a -q`
fi

echo -e "\e[33m ## 停止所有的 docker 容器 ## \e[0m"
./docker-compose-imooc down
echo -e "\e[33m ## 删除 配置文件 ## \e[0m"
rm -rf volumes
echo -e "\e[33m ## 删除 前端文件 ## \e[0m"
rm -rf config/nodejs/amis
echo -e "\e[33m ## 删除 前端依赖 ## \e[0m"
rm -rf config/nodejs/node_modules
echo -e "\e[33m ## 删除 jar 文件 ## \e[0m"
rm -rf jar
