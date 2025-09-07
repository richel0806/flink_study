#!/bin/bash


# 监控目录
flume_dir='volumes/flume/dataset-test'
file='event_20230101_test.log'
pid_f='volumes/flume/flume-to-kafka-test.pid'
log='volumes/flume/logs/flume.log'
echo "" > ${log}

# 移动日志文件
if [ -f "${flume_dir}/${file}.delete" ]; then
    rm -f ${flume_dir}/${file}.delete
fi

cp bin/test/${file} ${flume_dir}
ls ${flume_dir}


# 判断进程是否存在
if [ ! -f "${pid_f}" ]; then
    echo '启动flum-ng agent'
    ./docker-compose-imooc exec flume /opt/flume/bin/flume-ng agent -c /opt/flume/conf -f /imooc-flume-conf/kafka-sink-test.properties -n imooc-ng >/dev/null 2>&1 & echo $! > ${pid_f}
else
    pid=$(cat ${pid_f})
    echo $pid
    pid_exist=$(ps aux | awk '{print $2}'| grep -w $pid)
    echo $pid_exist
    
    if [ ! $pid_exist ];then

        echo '启动flum-ng agent'
        ./docker-compose-imooc exec flume /opt/flume/bin/flume-ng agent -c /opt/flume/conf -f /imooc-flume-conf/kafka-sink-test.properties -n imooc-ng >/dev/null 2>&1 & echo $! > ${pid_f}

    fi

fi

echo -e "\n"
echo -e "\e[33m ## 日志是 WARN 级别,没有错误输出就是数据已经写入Kafka ## \e[0m"
echo -e "\e[33m ## 日志在 volumes/flume/logs/flume.log ## \e[0m"
echo -e "\e[33m ## 可以执行 sh bin/test/kafka-consumer-test.sh 在Kafka查看数据 ## \e[0m"
echo -e "\e[33m ## 10秒后清屏 ## \e[0m"
timeout 10 tail -50f volumes/flume/logs/flume.log
clear

