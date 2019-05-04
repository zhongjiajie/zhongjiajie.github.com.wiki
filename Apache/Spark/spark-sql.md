# spark-sql

## FAQ

* 缓存表,实现hive的`with <table_name> as (<select clause>)`,两者都只对当前session有效,spark最好手动删除cache表,hive with clause会在当前session退出的时候自动注销with创建的表.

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