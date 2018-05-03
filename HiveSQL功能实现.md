# HQL功能实现

## DDL

* [Hive 删除所有的分区][2]`alter table table_name drop if exists partition (partition_dec<>'')`
* 删除一个分区一个范围的值`ALTER TABLE myTable DROP PARTITION (date < 'date1'), PARTITION (date >'date2');`
* 创建临时表`create temporary table temp_table(……)`:Hive从`0.14.0`开始,注意点如下:
  * 如果创建的临时表表名已存在，那么当前session引用到该表名时实际用的是临时表，只有drop或rename临时表名才能使用原始表
  * 临时表限制：不支持分区字段和创建索引

## 时间相关

* hive中将string转成date类型
  * 最简单 `cast('2017-01-01' as date)` 只能是yyyy-MM-dd 类型
  * 任意类型通过unix时间转 `from_unixtime(bigint unix_timestamp(string '20170101', 'yyyyMMdd'), 'yyyy-MM-dd')`

* 计算时间差
  * `datediff('2017-01-01', '2017-01-02')`前面时间-后面时间，参数接受默认的格式是'yyyy-MM-dd'
  * 结合`from_unixtimestamp`和`unix_timestamp`两个函数，可以实现各种类型时间时间差的计算

## 判断相关

* 判断一个字段中是否全是数字: `select 1 from iteblog where '123456' rlike '^\\d+$';`

## 条件相关

* if coalesce和case when三者的区别

```shell
Hive supports three types of conditional functions. These functions are listed below:
IF( Test Condition, True Value, False Value )
The IF condition evaluates the “Test Condition” and if the “Test Condition” is true, then it returns the “True Value”. Otherwise, it returns the False Value.
Example: IF(1=1, 'working', 'not working') returns 'working'

COALESCE( value1,value2,... )
The COALESCE function returns the fist not NULL value from the list of values. If all the values in the list are NULL, then it returns NULL.
Example: COALESCE(NULL,NULL,5,NULL,4) returns 5

CASE Statement
The syntax for the case statement is:
CASE  [ expression ]
  WHEN condition1 THEN result1
  WHEN condition2 THEN result2
  ...
  WHEN conditionn THEN resultn
  ELSE result
END
Here expression is optional. It is the value that you are comparing to the list of conditions. (ie: condition1, condition2, ... conditionn).

All the conditions must be of same datatype. Conditions are evaluated in the order listed. Once a condition is found to be true, the case statement will return the result and not evaluate the conditions any further.

All the results must be of same datatype. This is the value returned once a condition is found to be true.

IF no condition is found to be true, then the case statement will return the value in the ELSE clause. If the ELSE clause is omitted and no condition is found to be true, then the case statement will return NULL

Example:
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

* 如果字段是空换成0

没有直接可以使用的函数，可以结合COALESCE函数实现，`COALESCE(column,CAST(0 AS BIGINT))`或者 `COALESCE(column, 0L)`

## 正则

* where中使用正则：`rlike`和`regexp`用的是 Java regular
* 字符串正则：`regexp_extract`

## 其他功能

* [hive lateral view 与 explode详解][1]

## Ref
[1]: http://blog.csdn.net/bitcarmanlee/article/details/51926530
[2]: https://stackoverflow.com/questions/46307667/how-do-i-drop-all-partitions-at-once-in-hive