#!/usr/bin/env bash

proc_name="shadowsocks"
number=$(ps aux | grep $proc_name | grep -v grep | wc -l)
if [ $number -eq 0 ]; then
  ssserver -c /opt/shadowsocks/shadowsocks-conf.json -d start
fi
