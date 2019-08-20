# hive-ddl(Data Definition Language)

## alter

* [Hive 删除所有的分区][3]`alter table table_name drop if exists partition (partition_dec<>'')`
* 删除一个分区一个范围的值`ALTER TABLE myTable DROP PARTITION (date < 'date1'), PARTITION (date >'date2');`

## create table

* 创建临时表`create temporary table temp_table(……)`:Hive从`0.14.0`开始,注意点如下:
  * 如果创建的临时表表名已存在，那么当前session引用到该表名时实际用的是临时表，只有drop或rename临时表名才能使用原始表
  * 临时表限制：不支持分区字段和创建索引

### TBLPROPERTIES

部分的TBLPROPERTIES默认就有的,例如*last_modified_user*以及*last_modified_time*

* `auto.purge`: **可以提高insert overwrite的效率,但失败会丢失之前的数据**默认是false,设置方法是`TBLPROPERTIES ("auto.purge"="true") or ("auto.purge"="false")`,在[hive2.3以后][1]`insert overwrite`如果设置了属性为true,源表的数据不会放进**Trash**文件夹,这个属性只对managed tables内部表生效,对外部表不生效.
* `serialization.null.format'=''`: 将格式为对应格式的值设置成空值, 由于是文件系统,可能从外面导数据进来,导入的数据可能对空值的描述都不一样,所以有空值格式描述,一般设置的值为`'\N' 'null' 'NULL' ''`

## Managed and External Tables(内部表和外部表)

By default Hive creates managed tables, where files, metadata and statistics are managed by internal Hive processes. For details on the differences between managed and external table see [Managed vs. External Tables][2].

[1]: https://issues.apache.org/jira/browse/HIVE-15880
[2]: https://cwiki.apache.org/confluence/display/Hive/Managed+vs.+External+Tables
[3]: https://stackoverflow.com/questions/46307667/how-do-i-drop-all-partitions-at-once-in-hive
