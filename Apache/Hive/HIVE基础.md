# HIVE基础

* [what is transient_lastDdlTime - Hive lastDdlTime][1]
* [HIVE 基础介绍][2]

## 关键要点

* 内部表和外部表最本质的区别：HIVE拥有托管表的数据
* SerDe, not the DDL, defines the table schema. Some SerDe implementations use the DDL for configuration, but the SerDe can also override that.

## 相关配置

### exec配置

* `hive.exec.dynamic.partition`: 是否开启动态分区功能，默认false关闭
* `hive.exec.dynamic.partition.mode`: 动态分区的模式，默认strict，表示必须指定至少一个分区为静态分区，nonstrict模式表示允许所有的分区字段都可以使用动态分区
* `hive.exec.max.dynamic.partitions.pernode`: 每个执行MR的节点上，最大可以创建多少个动态分区,默认100
* `hive.exec.max.dynamic.partitions`: MR的节点上，最大一共可以创建多少个动态分区,默认1000
* `hive.exec.max.created.files`: MR Job中，最大可以创建多少个HDFS文件,默认100000

### mapreduce

* `mapreduce.map.memory.mbs`: map任务的物理内存分配值，常见设置为1GB,2GB,4GB等
* `mapreduce.input.fileinputformat.split.maxsize`,`mapreduce.input.fileinputformat.split.minsize`: 这个两个参数联合起来用，主要是为了方便控制mapreduce的map数量。比如我设置为1073741824，就是为了让每个map处理1GB的文件

## FAQ

### hive中没有移除运行时的stage文件夹

* [Hive queries generating mismanaged staging directories][3]
* [hive overwrite directory move process as distcp][4]
* ["INSERT OVERWRITE" query is very slow because it creates one "distcp" per file to copy data from staging directory to target directory][5]: 相关的jira ticket
* [hive产生很多.staging_hive文件][6]

```xml
<property>
    <name>hive.exec.stagingdir</name>
    <!-- 或者使用 <value>/tmp/staging/.hive-staging</value> -->
    <value>${hive.exec.scratchdir}/.hive-staging</value>
</property>
```

* 如果是spark on yarn,调用了hive的接口,可以将上面的配置写入`spark-hive-site-override`
* 如果私用的是beeline/hive-cli,可以使用`beeline --hiveconf hive.exec.stagingdir=/tmp/{myusername}/path/to`完成设置

### hive集成elasticsearch

[Apache Hive integration][7]: 有关于如何集成hive

---

[1]: http://mail-archives.apache.org/mod_mbox/hive-user/201601.mbox/%3C027201d148d4$548c6a10$fda53e30$@peridale.co.uk%3E
[2]: https://mp.weixin.qq.com/s?__biz=MzIzODExMDE5MA==&mid=2694182433&idx=1&sn=687b754cddc7255026434c683f487ac0&scene=21
[3]: https://stackoverflow.com/a/35583803/7152658
[4]: https://stackoverflow.com/a/35583367/7152658
[5]: https://issues.apache.org/jira/browse/HIVE-11940
[6]: https://my.oschina.net/cjun/blog/800603
[7]: https://www.elastic.co/guide/en/elasticsearch/hadoop/current/hive.html
