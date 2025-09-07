#!/bin/sh

dpkg -i /clickhouse-common-static_21.1.9.41_amd64.deb
dpkg -i /clickhouse-client_21.1.9.41_all.deb

/etc/init.d/cron start

tail -f /dev/null