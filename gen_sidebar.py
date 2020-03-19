#!/bin/python3
# -*- coding:utf-8 -*-

from pathlib import Path
import os

SKIP = {
    # sys ignore
    ".vscode",
    ".git",
    ".gitignore",
    ".gitmodules",
    ".git",
    # self ignore
    "private",
    "TMP",
    "img",
    "_Footer.md",
    "_Sidebar.md",
    "gen_sidebar.py",
    "Home.md",
    "TODO.md",
}
INCLUD_EXT = {
    "md"
}
SPACE = " "
HOME = "Home.md"
TOC = "_Sidebar.md"
PWD = os.path.dirname(os.path.realpath(__file__))

def file_name_ext(name):
    idx = name.rfind(".")
    if idx != -1:
        return name[:idx], name[idx+1:]
    else:
        return name, ""

def toc_symbol(name, level=0, dir=False):
    INDENT = SPACE * 2
    if dir:
        return "{}- {}\n".format(INDENT * level, name)
    else:
        return "{}- [[{}]]\n".format(INDENT * level, name)

def write_sort_dir_deep_first(d, writer=None, level=0):
    order_file = ""
    for dir_file in sorted(os.listdir(d)):
        relative_path = os.path.join(d, dir_file)
        name, ext = file_name_ext(dir_file)
        if dir_file in SKIP:
            continue
        elif os.path.isdir(relative_path):
            writer.write(toc_symbol(name, level, dir=True))
            write_sort_dir_deep_first(relative_path, writer, level=level+1)
        elif os.path.isfile(relative_path) and ext in INCLUD_EXT:
            order_file += toc_symbol(name, level)
    writer.write(order_file)

with open(HOME, "w+") as w:
    w.write("# Welcome to zhongjiajie's wiki\n\nzhongjiajie's wiki is a place to take my usual note.\n\n")
    write_sort_dir_deep_first(PWD, w)

with open(TOC, "w+") as w:
    w.write("[[Home]]\n\n")
    w.write("[zhongjiajie's Blog](http://www.zhongjiajie.com)\n")
