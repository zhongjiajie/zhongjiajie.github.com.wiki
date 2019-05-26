# HIVE-dml

## 显示系统内容

* `show functions;`: 显示全部已有函数
* `desc function substr;`: 某函数的描述

## 设置相关

* hive 设置动态分区,并插入动态分区表

  ```sql
  set hive.exec.dynamic.partition=true;
  insert overwrite table table_name partition(part_desc) select column from srv_table_name
  ```

### Join

[LanguageManual Joins][1]: 关于如何join及如果优化的手册

## 功能实现

### 正则

* where中使用正则：`rlike`和`regexp`用的是 Java regular
* 判断字段field是否是全都是数字的形式: `where field rlike '^\\d+$'`
* 正则提取连续的数字,[eg][2]: `regexp_extract(field, '[0-9]*', 0)`

### 条件相关

#### if coalesce和case when三者的区别

Hive supports three types of `conditional functions`. These functions are listed below:

* `IF( Test Condition, True Value, False Value )`: The IF condition evaluates the "Test Condition" and if the "Test Condition" is true, then it returns the "True Value". Otherwise, it returns the False Value. Example: `IF(1=1, 'working', 'not working') returns` 'working'

* `COALESCE( value1,value2,... )`: The COALESCE function returns the fist not NULL value from the list of values. If all the values in the list are NULL, then it returns NULL. Example: `COALESCE(NULL,NULL,5,NULL,4)` returns 5. `COALESCE(column,CAST(0 AS BIGINT))` and `COALESCE(column, 0L)`

* `CASE Statement`: The syntax for the case statement is:

  ```sql
  CASE  [ expression ]
    WHEN condition1 THEN result1
    WHEN condition2 THEN result2
    ...
    WHEN conditionn THEN resultn
    ELSE result
  END
  ```

  Here expression is optional. It is the value that you are comparing to the list of conditions. (ie: condition1, condition2, ... conditionn).

  All the conditions must be of **same datatype**. Conditions are evaluated in the order listed. Once a condition is found to be true, the case statement will return the result and not evaluate the conditions any further.

  All the results must be of same datatype. This is the value returned once a condition is found to be true.

  IF no condition is found to be true, then the case statement will return the value in the ELSE clause. If the ELSE clause is omitted and no condition is found to be true, then the case statement will return NULL

  Example:

  ```sql
  CASE Fruit
    WHEN 'APPLE' THEN 'The owner is APPLE'
    WHEN 'ORANGE' THEN 'The owner is ORANGE'
    ELSE 'It is another Fruit'
  END
  The other form of CASE is

  CASE
    WHEN Fruit = 'APPLE' THEN 'The owner is APPLE'
    WHEN Fruit = 'ORANGE' THEN 'The owner is ORANGE'
    ELSE 'It is another Fruit'
  END
  ```

### 时间相关

* hive中将string转成date类型
  * 最简单 `cast('2017-01-01' as date)` 只能是yyyy-MM-dd 类型
  * 任意类型通过unix时间转 `from_unixtime(bigint unix_timestamp(string '20170101', 'yyyyMMdd'), 'yyyy-MM-dd')`

* 计算时间差
  * `datediff('2017-01-01', '2017-01-02')`前面时间-后面时间，参数接受默认的格式是'yyyy-MM-dd'
  * 结合`from_unixtimestamp`和`unix_timestamp`两个函数，可以实现各种类型时间时间差的计算

## 高阶函数

* [hive lateral view 与 explode详解][3]

## FAQ

* hive中,大表与大表关联,关联的key发生数据倾斜,对关联的key作分桶,能提高3倍效率左右
* hiveserver2中,如果直接使用spark的`start-thriftserver.sh`启动且spark版本在1.5.1或者左右的,`insert into table table values`失败的话,可以使用`insert into table <tablename> select * from (select 'col1', 'col2') t;`完成数据插入
* 直接将hive分区表的数据直接插入hdfs之后在hive客户端找不到对应的分区和数据,这是因为在hive的元数据库中没有相应的分区信息,可以在hive客户端中运行`msck repair table <tablename>`方式让hive自动发现分区,或者直接用HQL更新元数据`alter table <tablename> add partition (partition_column) location '/hadoop-file-system-location';`

### 删除分区

* 删除指定分区: `alter table <TABLE_NAME> drop partition(ds='20180101')`
* 删除所有分区: `alter table <TABLE_NAME> drop partition(ds<>'')`
* 删除一个范围的分区: `alter table <TABLE_NAME> drop partition(ds>'20180414',ds<'20180416')`

---

[1]: https://cwiki.apache.org/confluence/display/Hive/LanguageManual+Joins
[2]: https://stackoverflow.com/a/14371890
[3]: http://blog.csdn.net/bitcarmanlee/article/details/51926530
