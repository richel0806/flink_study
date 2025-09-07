#!/bin/bash


# consume test-topic

./docker-compose-imooc exec kafka1 /opt/kafka/bin/kafka-console-producer.sh --bootstrap-server kafka1:9092 --topic imooctest