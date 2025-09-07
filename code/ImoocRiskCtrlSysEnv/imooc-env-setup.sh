#!/bin/bash

echo -e "\n"
echo -e "\e[32m ========= 清空数据 ============== \e[0m"
echo -e "\n"
sh bin/sbin/clear-data.sh

# 临时关闭 swap
swapoff -a

echo -e "\n"
echo -e "\e[32m ========= 解压压缩包 ============== \e[0m"
echo -e "\n"
sh bin/sbin/make-data.sh


chmod 777 -R ./*

echo -e "\n"
echo -e "\e[32m ========= 构建镜像 ============== \e[0m"
echo -e "\n"
sh bin/sbin/images-build.sh

echo -e "\n"
echo -e "\e[32m ========= 初始化组件 ============== \e[0m"
echo -e "\n"
sh bin/tools/start-clickhouse.sh
sh bin/tools/start-hbase.sh
sh bin/tools/start-mysql.sh
echo -e "\e[33m ### 等待20秒,让组件完全启动 不要终止程序 安装还没完成 #### \e[0m"
echo -e "\e[33m ### 等待20秒,让组件完全启动 不要终止程序 安装还没完成 #### \e[0m"
echo -e "\e[33m ### 等待20秒,让组件完全启动 不要终止程序 安装还没完成 #### \e[0m"
echo -e "\e[33m ### 等待20秒,让组件完全启动 不要终止程序 安装还没完成 #### \e[0m"
echo -e "\e[33m ### 等待20秒,让组件完全启动 不要终止程序 安装还没完成 #### \e[0m"
echo -e "\e[33m ### 等待20秒,让组件完全启动 不要终止程序 安装还没完成 #### \e[0m"
echo -e "\e[33m ### 等待20秒,让组件完全启动 不要终止程序 安装还没完成 #### \e[0m"
echo -e "\e[33m ### 等待20秒,让组件完全启动 不要终止程序 安装还没完成 #### \e[0m"
echo -e "\e[33m ### 等待20秒,让组件完全启动 不要终止程序 安装还没完成 #### \e[0m"
sleep 20

echo -e "\n"
echo -e "\e[32m ========= 创建 clickhouse 表 ============== \e[0m"
echo -e "\n"
sh bin/sbin/clickhouse-create-table.sh


echo -e "\n"
echo -e "\e[32m ========= 创建 hbase 表 ============== \e[0m"
echo -e "\n"
sh bin/sbin/hbase-create-table.sh


echo -e "\n"
echo -e "\e[32m ========= 创建 mysql 表 ============== \e[0m"
echo -e "\n"
sh bin/sbin/mysql-init.sh


echo -e "\n"
echo -e "\e[32m ========= 关闭所有容器 ============== \e[0m"
echo -e "\n"
docker-compose down


echo -e "\n"
echo -e "\e[32m =============== 安装结束 ============== \e[0m"
echo -e "\n"

echo -e "\e[33m ####### Flink 启动脚本 ########## \e[0m"
echo "sh bin/tools/start-flink.sh"
echo "http://flink:8081/"
echo -e "\n"

echo -e "\e[33m ####### Hbase 启动脚本 ########## \e[0m"
echo "sh bin/tools/start-hbase.sh"
echo "master: http://hbase:60010/"
echo "regionserver: http://hbase:60030/"
echo "hdfs: http://hadoop:50070/"
echo "datanode: http://hadoop:50075/"
echo "resourcemanager: http://hadoop:8088/"
echo "nodemanager: http://hadoop:8042/"
echo "进入命令行: sh bin/tools/hbase-shell.sh"
echo "进入命令行: sh bin/tools/phoenix-shell.sh"
echo -e "\n"

echo -e "\e[33m ####### Kafka 启动脚本 ########## \e[0m"
echo "sh bin/tools/start-kafka.sh"
echo "终端1 Kafka生产数据: sh bin/test/kafka-producer-test.sh"
echo "终端2 Kafka消费数据: sh bin/test/kafka-consumer-test.sh"
echo -e "\n"

echo -e "\e[33m ####### ClickHouse 启动脚本 ########## \e[0m"
echo "sh bin/tools/start-clickhouse.sh"
echo "进入命令行: sh bin/tools/clickhouse-shell.sh"
echo -e "\n"

echo -e "\e[33m ####### Flume 启动脚本 ########## \e[0m"
echo "sh bin/tools/start-flume.sh"
echo -e "\n"

echo -e "\e[33m ####### Redis 启动脚本 ########## \e[0m"
echo "sh bin/tools/start-redis.sh"
echo -e "\n"

echo -e "\e[33m ####### Mysql 启动脚本 ########## \e[0m"
echo "sh bin/tools/start-mysql.sh"
echo "进入命令行: sh bin/tools/mysql-shell.sh"
echo -e "\n"

echo -e "\e[33m ####### flume 导入数据到 Kafka (需要启动两个终端) ########## \e[0m"
echo "终端1 Flume导数据: sh bin/test/flume-to-kafka-test.sh"
echo "终端2 Kafka消费数据: sh bin/test/kafka-consumer-test.sh"
echo -e "\n"


echo -e "\e[33m ####### 普罗米修斯监控 启动脚本 && WebUI ########## \e[0m"
echo "sh bin/tools/start-prometheus.sh"
echo "grafana: http://grafana:3000/"
echo "用户名: admin, 密码: 123456"
echo -e "\n"

echo -e "\e[33m ####### 风控引擎运营后台 启动脚本 ########## \e[0m"
echo "sh bin/tools/start-nodejs.sh"
echo "http://nodejs:6080"
echo -e "\n"

echo -e "\e[33m ####### 项目定时任务模块 启动脚本 ########## \e[0m"
echo "sh start-module-crontab.sh"
echo -e "\n"