#!/usr/bin/env bash

set -euo pipefail

SPARK_HOME="/Users/zhongjiajie/Documents/dist/spark-2.4.5-bin-hadoop2.7"
SPARK_HOSTNAME="localhost"

# color hint echo
checho() {
    # color
    RED="\033[0;31m"
    GREEN="\033[0;32m"
    YELLOW="\033[1;33m"
    NC="\033[0m"
    # hint symbol
    BIG="===>"
    SMALL="  ->"
    # don't use !/bin/sh which will raise error
    printf "${!1}${!2} ${3} ${NC}\n"
}

start() {
    checho "GREEN" "BIG" "Start spark master slave and thriftserver"
    checho "YELLOW" "SMALL" "Change working directory to $SPARK_HOME"
    cd "$SPARK_HOME"

    checho "YELLOW" "SMALL" "Start spark master"
    ./sbin/start-master.sh

    checho "YELLOW" "SMALL" "Start spark slave at spark://$SPARK_HOSTNAME:7077"
    ./sbin/start-slave.sh spark://$SPARK_HOSTNAME:7077

    checho "YELLOW" "SMALL" "Start spark thriftserver"
    ./sbin/start-thriftserver.sh
}

stop() {
    checho "GREEN" "BIG" "Stop spark master slave and thriftserver"
    checho "YELLOW" "SMALL" "Change working directory to $SPARK_HOME"
    cd "$SPARK_HOME"

    checho "YELLOW" "SMALL" "Stop spark thriftserver"
    ./sbin/stop-thriftserver.sh

    checho "YELLOW" "SMALL" "Stop spark slave at spark://$SPARK_HOSTNAME:7077"
    ./sbin/stop-slave.sh

    checho "YELLOW" "SMALL" "Stop spark master"
    ./sbin/stop-master.sh
}

beeline() {
    checho "GREEN" "BIG" "Connect spark thriftserver with beeline"
    checho "YELLOW" "SMALL" "Change working directory to $SPARK_HOME"
    cd "$SPARK_HOME"

    checho "YELLOW" "SMALL" "Connect with host and port localhost:10000"
    ./bin/beeline -u jdbc:hive2://localhost:10000/default
}

"$@"
