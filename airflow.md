# airflow

## quick tips

* **Ad Hoc Query**模块中，用hive的快速查询要用conn_type为`hiveserver2`的链接

* [default_args参数中包含延迟的任务会报错][1]

## Ref

* [Deferred DAG assignment breaks with default_args][1]

[1]: https://issues.apache.org/jira/browse/AIRFLOW-733