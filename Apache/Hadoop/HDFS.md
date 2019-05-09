# HDFS

## cli

全部的命令行参考[Hadoop-The File System (FS) shell][1]

### ls

查看目录下的文件

* `hdfs dfs -ls /path`: 查看`/path`下面有什么文件
* `hdfs dfs -ls -t -r /path`: 按时间倒序
* `hdfs dfs -ls /path | awk '{ print $8 }' | xargs -I % echo 'hdfs dfs -du -s %' | sh`: 查看指定路径下各个文件夹的容量大小

相关的option:

* `-h`: 人更易读懂的描述
* `-r`: 反转,倒序
* `-t`: 按照时间排序
* `-R`: 递归文件夹,知道显示文件

### rm

删除指定文件或文件夹

相关的option:

* `-r`: 删除文件夹
* `-skipTrash`: 跳过回收站,直接删除文件

### cat

读取文件`hdfs dfs -cat <HDFS_FILE_PATH>`

### du

查看文件/文件夹大小`hdfs dfs -du <HDFS_PATH>`

相关option:

* `-h`: 人更易读懂的描述

### other

* `hdfs dfs -expunge`: 清空回收站

## FAQ

### hadoop fs和hdfs dfs的区别

[difference between "hadoop fs" and "hdfs dfs" shell commands][2]

* `hadoop fs`: [根据官网][1]The File System (FS) shell includes various shell-like commands that directly interact with the Hadoop Distributed File System (HDFS) as well as other file systems that Hadoop supports, such as Local FS, WebHDFS, S3 FS, and others.

[[/img/Apache/Hadoop/diff_hadoop_fs_and_dfs_fs.png|hadoop_fs_hdfs_dfs]]

---

[1]: https://hadoop.apache.org/docs/current/hadoop-project-dist/hadoop-common/FileSystemShell.html
[2]: https://stackoverflow.com/questions/18142960/whats-the-difference-between-hadoop-fs-shell-commands-and-hdfs-dfs-shell-co
