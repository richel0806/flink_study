#!/bin/bash

./docker-compose-imooc stop kafka1
./docker-compose-imooc rm -f kafka1
./docker-compose-imooc stop zookeeper
./docker-compose-imooc rm -f zookeeper

source bin/tools/start-kafka.sh