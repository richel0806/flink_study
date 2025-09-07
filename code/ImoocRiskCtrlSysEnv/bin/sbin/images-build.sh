#!/bin/bash

## hbase 镜像
docker rmi imoocriskctrlsysenv-hbase:latest
./docker-compose-imooc build hbase

## crontab 镜像
docker rmi imoocriskctrlsysenv-crontab:latest
./docker-compose-imooc build crontab