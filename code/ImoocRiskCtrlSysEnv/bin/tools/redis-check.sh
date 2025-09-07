#!/bin/bash

./docker-compose-imooc exec redis redis-cli --cluster check 127.0.0.1:7000