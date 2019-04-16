# HDFS

## cli

### ls

查看目录下的文件

* `hadoop fs -ls /path`: 查看`/path`下面有什么文件
* `hadoop fs -ls -t -r /path`: 按时间倒序
* `hadoop fs -ls /path | awk '{ print $9 }' | xargs -I % echo 'hadoop fs -du -s %' | sh`: 查看指定路径下各个文件夹的容量大小
