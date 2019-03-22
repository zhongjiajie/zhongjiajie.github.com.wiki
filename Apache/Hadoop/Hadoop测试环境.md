# Hadoop

## 单机版测试安装

* [Hadoop-Setting up a Single Node Cluster][1]
* [Hive-GettingStarted][2]

## udf

### 编写udf

编写Hive UDF有两种方式：

* `extends UDF`,重写`evaluate`方法
* `extends GenericUDF`,重写`initialize` `getDisplayString` `evaluate`方法

### 临时udf

* 编写udf,打包
* `add jar /path/to/jar`
* `create temporary function <function_name> as 'com.ly.udf.HelloWorld'`
* `select <function_name>(param);`

### 永久udf

将udf的jar包上传到hdfs中,创建的时候指定hdfs中的路径

* `hadoop fs -put /local/path /hdfs/path`
* `create function default.add as 'com.bigdata.add' using jar 'hdfs:///service/add.jar'`

### spark udf

https://github.com/limegurutech/spark-udf-java/blob/master/src/main/java/com/limeguru/tutorial/SingleColumnUDF.java

启动spark:master`$SPARK_HOME/sbin/start-master.sh`,slave:`$SPARK_HOME/sbin/start-slave.sh --master spark://ubuntu:7077`,thriftserver:`$SPARK_HOME/sbin/start-thriftserver.sh --master spark://ubuntu:7077 --hiveconf hive.server2.thrift.port=10086`,beeline:`$SPARK_HOME/bin/beeline -u jdbc:hive2://ubuntu:10086`

* `sqlContext.udf.register("makeDt", makeDT(_:String,_:String,_:String))`: 只是对sql可见,对DataFrame API不可见
* ``

### jar包相关

* `add jar /path/to/jar`:将指定位置的jar包添加到**classpath**,可以是本地文件也可以是hdfs文件
* `list jar`:显示已经添加到**classpath**的变量
* ``:删除已经添加到classpath的jar包

### spark on yarn

* yarn-client vs yarn-cluster: https://stackoverflow.com/a/21000653

### tmp

add jar /home/zhongjiajie/Documents/project/UDF/build/libs/UDF.jar;
create temporary function helloworld as 'com.ly.udf.HelloWorld';
select helloworld('safdasf');
select helloworld();
desc function helloworld;
create temporary function idcheck as 'com.ly.udf.IDCard_Check';
select idcheck('441381199403314716');
select idcheck('44138119940331471x');
create temporary function idAge as 'com.ly.udf.IDCard_GetAge';

## ref

* [Hadoop-Setting up a Single Node Cluster][1]
* [Hive-GettingStarted][2]

[1]: https://hadoop.apache.org/docs/stable/hadoop-project-dist/hadoop-common/SingleCluster.html
[2]: https://cwiki.apache.org/confluence/display/Hive/GettingStarted