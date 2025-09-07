FROM debian:bullseye

ENV TZ=Asia/Shanghai \
    DEBIAN_FRONTEND=noninteractive

RUN ln -fs /usr/share/zoneinfo/${TZ} /etc/localtime \
    && echo ${TZ} > /etc/timezone \
    && dpkg-reconfigure --frontend noninteractive tzdata \
    && rm -rf /var/lib/apt/lists/*

ADD sources.list /etc/apt/
COPY clickhouse-client_21.1.9.41_all.deb /
COPY clickhouse-common-static_21.1.9.41_amd64.deb /

RUN apt-get update && apt-get -y install cron 


ADD entrypoint.sh /entrypoint.sh

# 启动crontab 进程
ENTRYPOINT ["/entrypoint.sh"]

# 定时任务脚本放在 /sh
# 每分钟执行
RUN (crontab -l ; echo '*/1 * * * * /sh/to-flume-secondrun.sh >> /logs/to-flume-cron.log 2>&1 &';echo '*/1 * * * * /sh/ch-secondrun.sh >> /logs/ch-cron.log 2>&1 &' ) | crontab -