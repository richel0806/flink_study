#!/bin/bash

echo -e "\n"
echo -e "\e[33m ## 解压 amis.tar.gz ## \e[0m"
tar xzf ../amis.tar.gz
echo -e "\e[33m ## 解压 nodejs.tar.gz ## \e[0m"
tar xzf ../nodejs.tar.gz
echo -e "\e[33m ## 解压 docker-compose.tar.gz ## \e[0m"
tar xzf ../docker-compose.tar.gz

mv docker-compose ./docker-compose-imooc
chmod +x docker-compose-imooc
docker -v
./docker-compose-imooc -v
mv amis config/nodejs/
mv node_modules config/nodejs/
echo -e "\e[33m ## 移动 amis,node_modules 到 config/nodejs ## \e[0m"
ls config/nodejs/
cp ../flink-shaded-hadoop-2-uber-2.8.3-10.0.jar config/hadoop/
echo -e "\e[33m ## 移动 flink-shaded-hadoop-2-uber-2.8.3-10.0.jar 到 config/hadoop ## \e[0m"
ls config/hadoop/
cp ../clickhouse* config/crontab/
echo -e "\e[33m ## 移动 clickhouse deb包 到 config/crontab ## \e[0m"
ls config/crontab/
cp -r ../jar ./

echo -e "\e[33m ## 创建 volumes 外挂文件夹  ## \e[0m"
mkdir -p volumes/zookeeper/data
mkdir -p volumes/dfs/name
mkdir -p volumes/dfs/data
mkdir -p volumes/dfs/tmp
mkdir -p volumes/clickhouse
mkdir -p volumes/redis
mkdir -p volumes/flume/imooc-chn-chk
mkdir -p volumes/flume/imooc-chn-data
mkdir -p volumes/flume/imooc-position
mkdir -p volumes/flume/dataset
mkdir -p volumes/flume/dataset-test
mkdir -p volumes/flume/logs
mkdir -p volumes/prometheus/grafana-data
mkdir -p volumes/mysql/data
mkdir -p volumes/crontab/logs

echo -e "\e[33m ## 创建 taildir_position.json  ## \e[0m"
touch volumes/flume/imooc-position/taildir_position.json
