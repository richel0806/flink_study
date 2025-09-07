#!/bin/bash

./docker-compose-imooc cp bin/scripts/hbase-create-table.txt hbase:/
./docker-compose-imooc exec hbase /bin/bash -c "hbase shell /hbase-create-table.txt"