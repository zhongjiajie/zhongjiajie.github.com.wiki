# hive-ddl

## create table

### TBLPROPERTIES

部分的TBLPROPERTIES默认就有的,例如*last_modified_user*以及*last_modified_time*

* auto.purge: **可以提高insert overwrite的效率,但失败会丢失之前的数据**默认是false,设置方法是`TBLPROPERTIES ("auto.purge"="true") or ("auto.purge"="false")`,在[hive2.3以后][1]`insert overwrite`如果设置了属性为true,源表的数据不会放进**Trash**文件夹,这个属性只对managed tables内部表生效,对外部表不生效.

## Managed and External Tables(内部表和外部表)

By default Hive creates managed tables, where files, metadata and statistics are managed by internal Hive processes. For details on the differences between managed and external table see [Managed vs. External Tables][2].

[1]: https://issues.apache.org/jira/browse/HIVE-15880
[2]: https://cwiki.apache.org/confluence/display/Hive/Managed+vs.+External+Tables
