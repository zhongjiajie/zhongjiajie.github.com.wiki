# Hive之UDF及MR

## UDF UDTF UDAF

Hive自定义函数包括三种UDF、UDAF、UDTF。使用方式 ：在HIVE会话中add 自定义函数的jar文件，然后创建function继而使用函数

* UDF(User-Defined-Function)： 一进一出
* UDAF(User- Defined Aggregation Funcation)： 聚集函数，多进一出。Count/max/min
* UDTF(User-Defined Table-Generating Functions)： 一进多出，如lateral view explore()