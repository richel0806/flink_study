#!/bin/bash


pid_f='volumes/flume/flume-to-kafka.pid'


# 判断进程是否存在
if [ ! -f "${pid_f}" ]; then
    echo '启动flum-ng agent'
    ./docker-compose-imooc exec flume /opt/flume/bin/flume-ng agent -c /opt/flume/conf -f /imooc-flume-conf/kafka-sink.properties -n imooc-ng -Dflume.monitoring.type=http -Dflume.monitoring.port=36001 >/dev/null 2>&1 & echo $! > ${pid_f}
else
    pid=$(cat ${pid_f})
    echo $pid
    pid_exist=$(ps aux | awk '{print $2}'| grep -w $pid)
    echo $pid_exist
    
    if [ ! $pid_exist ];then

        echo '启动flum-ng agent'
        ./docker-compose-imooc exec flume /opt/flume/bin/flume-ng agent -c /opt/flume/conf -f /imooc-flume-conf/kafka-sink.properties -n imooc-ng -Dflume.monitoring.type=http -Dflume.monitoring.port=36001 >/dev/null 2>&1 & echo $! > ${pid_f}

    fi

fi

echo -e "\n"
echo -e "\e[33m ## 日志是 WARN 级别,没有错误输出就是数据已经写入Kafka ## \e[0m"
echo -e "\e[33m ## 10秒后清屏 ## \e[0m"
timeout 10 tail -f volumes/flume/logs/flume.log
clear
echo -e "\e[32m ============ 监控目录数据 (后缀应该变为.delete) =============== \e[0m"
ls volumes/flume/dataset


