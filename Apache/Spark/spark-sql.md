# spark-sql

## spark-sql原理说明

* [Spark SQL 之 Join 实现][1]: 包含sparksql总体流程 join的基本要素 join基本实现流程

## DDL

* 删除非空数据库: `drop database <DATABASE> if exists cascade`

## NaN值

在字段类型是`float`以及`double`的时候对`not-a-number (NaN)`进行了特殊的处理

* NaN = NaN returns true.
* In aggregations, all NaN values are grouped together.
* NaN is treated as a normal value in join keys.
* NaN values go last when in ascending order, larger than any other numeric value.

## 执行计划

spark查看执行计划和RDBMS一样,使用的是`explain`关键字.执行计划中经常看到的`Tungsten`是[spark 1.4新的储存引擎][3],[这里][4]有关于,如果想要查看**逻辑计划和查询优化器**,使用`explain extended`

如果使用编程的方式,在spark1中使用`sqlContext.sql("your SQL query").explain(true)`,在spark2中使用`spark.sql("your SQL query").explain(true)`

### 执行计划部分解析

* `distribute by rand()`: 重新分区`TungstenExchange hashpartitioning(_nondeterministic#xxx,<PARTITION_NUM>)`,其中`_nondeterministic`对应的`rand`(如果是具体的filed就是显示`TungstenExchange hashpartitioning(filed#xxx,<PARTITION_NUM>)`),`PARTITION_NUM`和`set spark.shuffle.partitions=<PARTITION_NUM>`,**这个可以检查repartition是否和预想中的一样**
* `select field1, field2`: 选择了字段`Project [field1, field2]]`
* `from <TABLENAME>`: 扫描数据
  * 如果是`parquet`类型的表: `Scan ParquetRelation <DATABASE>.<TABLENAME>[field1, field2] InputPaths: hdfs://domain:port/path/to/TABLENAME_FOLDER`
  * 如果是`textfile`类型的表: `HiveTableScan [filed1, field2] MetastoreRelation <DATABASE>, <TABLENAME>, <NONE>, [(ds = <DS_CLAUSE>)]`,**注意: HiveTableScan spark2.0以下的版本会扫描全部的字段**,这是一个性能的bug,[SPARK-18642][2]已经修复了
* `where <CONDITION>`: 过滤条件`Filter (field <= <CONDITION>)`
* `<TABLENAME1> join <TABLENME2> on <FIELD1> = <FIELD2>`: 数据间的关联
  * `sortMergeJoin`: 包括`sortMergeLeftJoin`,一般的执行计划为

    ```sql
    +- Sort
    ```

* `limit <LIMIT_NUM>`: `Limit <LIMIT_NUM>`获取前几条

#### 执行计划注意事项

* 部分

## FAQ

### 缓存表的声明周期

缓存表,实现hive的`with <table_name> as (<select clause>)`,两者都只对当前session有效,spark最好手动删除cache表,hive with clause会在当前session退出的时候自动注销with创建的表.

  ```sql
  -- 缓存全表
  cache table <real_table_name>;
  -- 缓存结果表
  cache table <cache_table_name> as select * from <real_table_name>;
  -- 取消 cache 表
  uncache table <real_table_name|cache_table_name>;

  -- 当需要使用的时候再实现缓存的表 关键字 lazy 等到有action操作再缓存数据使用
  cache lazy table <real_table_name>
  ```

---

[1]: http://sharkdtu.com/posts/spark-sql-join.html
[2]: https://issues.apache.org/jira/browse/SPARK-18642
[3]: https://stackoverflow.com/a/37506388/7152658
[4]: https://stackoverflow.com/a/37513688/7152658
