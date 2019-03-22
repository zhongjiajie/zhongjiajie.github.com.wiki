# Hive

## Hive 基础相关

* [HIVE 基础介绍][2]
* [[beeline教程]]

## 文件储存格式textfile orc parquet的区别

todo

[Parquet vs ORC vs ORC with Snappy][3]

> ### 从矢量化的角度来说,其中主要的区别(correct as of Hive 2.0 and Spark 2.1):
> * Hive has a vectorized ORC reader but no vectorized parquet reader.
> * Spark has a vectorized parquet reader and no vectorized ORC reader.
> * Spark performs best with parquet, hive performs best with ORC.
> ### seen similar differences when running ORC and Parquet with Spark.
> ### Vectorization means that rows are decoded in batches, dramatically improving memory locality and cache utilization.

> 从优缺点来说
> * Parquet might be better if you have highly nested data, because it stores its elements as a tree like Google Dremel does (See here).
> * Apache ORC might be better if your file-structure is flattened.
> * And as far as I know parquet does not support Indexes yet. ORC comes with a light weight Index and since Hive 0.14 an additional Bloom Filter which might be helpful the better query response time especially when it comes to sum operations.

https://blog.csdn.net/jiangshouzhuang/article/details/51416744


## 函数相关

* `show functions;`: 显示全部已有函数
* `desc function substr;`: 某函数的描述

## HQL编程

[[HiveSQL功能实现]]
[[Hive之UDF及MR]]

## FAQ

* [what is transient_lastDdlTime - Hive lastDdlTime][1]
* hive 设置动态分区,并插入动态分区表`set hive.exec.dynamic.partition=true; insert overwrite table table_name partition(part_desc) select column from srv_table_name`
* 直接将hive分区表的数据插入hdfs之后在hive客户端找不到对应的分区和数据,这是因为在hive的元数据库中没有相应的分区信息,可以在hive客户端中运行`msck repair table <tablename>`方式让hive自动发现分区,或者直接用HQL更新元数据`alter table <tablename> add partition (partition_column) location '/hadoop-file-system-location';`
* hiveserver2中,如果直接使用spark的`start-thriftserver.sh`启动且spark版本在1.5.1或者左右的,`insert into table table values`失败的话,可以使用`insert into table <tablename> select * from (select 'col1', 'col2') t;`曲线完成运行

## Ref

* [HIVE 基础介绍][2]
* [Parquet vs ORC vs ORC with Snappy][3]

[1]: http://mail-archives.apache.org/mod_mbox/hive-user/201601.mbox/%3C027201d148d4$548c6a10$fda53e30$@peridale.co.uk%3E
[2]: https://mp.weixin.qq.com/s?__biz=MzIzODExMDE5MA==&mid=2694182433&idx=1&sn=687b754cddc7255026434c683f487ac0&scene=21
[3]: https://stackoverflow.com/questions/32373460/parquet-vs-orc-vs-orc-with-snappy