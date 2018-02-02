#!/usr/python3

import os
from PIL import Image

# infile = "/home/zhongjiajie/Pictures/vim-wallpapers.png"

pub_dir = os.getcwd()
src_dir = os.path.dirname(pub_dir) + "/src_img"

from filecmp import dircmp


def print_diff_files(dcmp):
    for name in dcmp.diff_files:
        print("diff_file %s found in %s and %s" % (name, dcmp.left, dcmp.right))
    for sub_dcmp in dcmp.subdirs.values():
        print_diff_files(sub_dcmp)


dcmp = dircmp(pub_dir, src_dir)
print_diff_files(dcmp)

# outfile = os.path.splitext(infile)[0] + ".thumbnail"
# if infile != outfile:
#     try:
#         im = Image.open(infile)
#         im.thumbnail(size)
#         im.save(outfile, "JPEG")
#     except IOError:
#         print("cannot create thumbnail for", infile)
