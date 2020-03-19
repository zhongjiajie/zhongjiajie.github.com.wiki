#!/bin/bash

# backup for ./git/hook/pre-hook, due to it's not under git track.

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

# run only some change have been staged
if [[ ! -z $(git diff --cached --name-only) ]]; then
    checho "GREEN" "BIG" "begin git per commit hook"
    $(which python3) gen_sidebar.py
    checho "YELLOW" "SMALL" "update Home.md and _Sidebar.md file"
    git add Home.md _Sidebar.md
    checho "GREEN" "BIG" "finish git per commit hook"
fi
