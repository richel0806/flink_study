#!/bin/bash


./docker-compose-imooc stop kafka1
./docker-compose-imooc rm -f kafka1
./docker-compose-imooc stop zookeeper
./docker-compose-imooc rm -f zookeeper
./docker-compose-imooc stop clickhouse
./docker-compose-imooc rm -f clickhouse
./docker-compose-imooc stop flume
./docker-compose-imooc rm -f flume
rm -rf volumes/crontab/logs/*
mkdir -p volumes/crontab/logs/to_flume
source bin/sbin/crontab-reset.sh


source bin/tools/start-kafka.sh
source bin/tools/start-flume.sh
source bin/tools/start-clickhouse.sh


./docker-compose-imooc up -d crontab

echo -e "\n"
source bin/tools/status.sh crontab

echo -e "\e[33m ### 等待5秒,让组件完全启动 #### \e[0m"
echo -e "\e[33m ### 等待5秒,让组件完全启动 #### \e[0m"
sleep 5

source bin/sbin/flume-to-kafka.sh
echo -e "\e[32m ## 稍等 30 秒会有日志输出 ## \e[0m"
echo -e "\e[32m ## 稍等 30 秒会有日志输出 ## \e[0m"
echo -e "\e[32m ## 稍等 30 秒会有日志输出 ## \e[0m"
for i in {30..1}
do
    echo -n 等待 $i 秒!!
    echo -ne "\r\r"
    sleep 1
done
echo -e "\n"
echo -e "\e[33m ## 下面打印日志文件源源不断移动到Flum监控目录 ## \e[0m"
echo -e "\e[33m ## 查看Flum到Kafka数据流可以打开grafana ## \e[0m"
echo -e "\e[33m ## 每2秒移动随机数量日志文件到Flume监控目录 ## \e[0m"
echo -e "\e[33m ## 查看 定时任务1 错误日志: tail -f volumes/crontab/logs/to-flume-cron.log ## \e[0m"
echo -e "\e[33m ## 查看 定时任务2 错误日志: tail -f volumes/crontab/logs/ch-cron.log ## \e[0m"
f=volumes/crontab/logs/to_flume/$(date '+%Y%m%d').log
echo "" >> ${f}
tail -f ${f}