# todo

## personal

### content

* python-collection: Counter
* git revert
* 写一篇小结 总结近期的开源情况
* airflow.md 将创建connection variables pool持续化到DAG中 将代码从ga网中拿出来

### format

* _sidebar.md git/git linux/linux需要修改名称
* Es-test remove
* DBS/Oracle很多错误提醒
* 本地图片储存问题
* docker-multi-stage
* 数据结构和算法
* 浏览器的一个请求从发送到返回都经历了什么,讲的越详细越好
  * 浏览器的一个请求从发送到返回都经历了什么
* py:可变对象不可变对象区别、 Python 垃圾回收机制之类的题目
* 记得让手写了快排,然后 Python 相关基础知识,一些 LeetCode 题,tcp 相关知识,epoll 服务模型、tornado 的一些原理 （ 可以看博主之前文章 tornado ioloop 分析 ）数据库知识 （ 坦白掌握不多 ）末尾问了下二分查找,一面就过了。
* [两个队列模拟栈](http://kubicode.me/2015/07/30/Algorithm/Queue-Stack/)
* 然后 hash 表又问了冲突解决方案,主要是拉链法和进位法
* 单链表逆置的题目
* 不过也算是答到了点子上,也就算过了。回去后特意看了看,缓存失效的解决方案,感兴趣的同学自行搜索 “缓存重建”。
* 相关库
  * pickle
  * argparse
  * from collections import Counter
  * @property
  * from __future__ import print_function
  * from string import Template
  * @property @abstractmethod
* dbs/mysql: [1][7][9][11]的链接
* Oracle.md

到git

### big event

* datax
  * datax兼容Python3和Python2
  * Es
    * datax Es 支持自定义日期类型
  * HDFS
    * 支持 parquet 文件读写
    * 支持文件 overwrite 方式写入
    * 不存在就创建分区
  * 日志
    * 日志可配置,可以调节减少日志文件,只输出错误的日志文件情况
* Airflow
  * airflow create_user -r Viewer -u viewer -p viewer -e viewer@viewer.com -l viewer -f viewer

    ```sh
    _mysql.connection.query(self, query)
    sqlalchemy.exc.ProgrammingError: (MySQLdb._exceptions.ProgrammingError) (1146, "Table 'airflow.ab_permission_view_role' doesn't exist") [SQL: 'SELECT ab_permission_view_role.id AS ab_permission_view_role_id, ab_permission_view_role.permission_view_id AS ab_permission_view_role_permission_view_id, ab_permission_view_role.role_id AS ab_permission_view_role_role_id \nFROM ab_permission_view_role INNER JOIN ab_permission_view ON ab_permission_view.id = ab_permission_view_role.permission_view_id INNER JOIN ab_view_menu ON ab_view_menu.id = ab_permission_view.view_menu_id \nWHERE ab_permission_view_role.role_id = %s AND ab_permission_view.view_menu_id != %s'] [parameters: (4, 51)] (Background on this error at: http://sqlalche.me/e/f405)
    ```

    fix: `airflow.cfg`配置`rbac=true`

  * scheduler keep warning

    ```sh
    [2019-05-07 08:53:19,412] {sqlalchemy.py:81} WARNING - DB connection invalidated.
    Reconnecting...
    [2019-05-07 08:53:30,423] {sqlalchemy.py:81} WARNING - DB connection invalidated. Reconnecting...
    [2019-05-07 08:53:41,435] {sqlalchemy.py:81} WARNING - DB connection invalidated. Reconnecting...
    [2019-05-07 08:53:52,447] {sqlalchemy.py:81} WARNING - DB connection invalidated. Reconnecting...
    [2019-05-07 08:54:03,457] {sqlalchemy.py:81} WARNING - DB connection invalidated. Reconnecting...
    [2019-05-07 08:54:14,472] {sqlalchemy.py:81} WARNING - DB connection invalidated. Reconnecting...
    ```

  * 是否需要在FAQ中加入这个说明 https://apache-airflow.slack.com/archives/DCUN3EFFZ/p1557199957000100

## work

### 平台交接

* spark1 spark2 的区别
* spark 和 hive 的关系
* Ambari 怎么安装新的组件
* 怎么导出/导入配置信息
* spark total memory怎么计算? driver + executor?
* https://spark.apache.org/docs/1.6.1/running-on-yarn.html#spark-properties
  * spark.driver.memory 可以删除? spark.yarn.am.memory
  * spark.yarn.jar
* STS向yarn申请资源的时候平衡在多台机器上
* spark thrift server检测失败后自动重启
* 文件类型设置了`parquet`,压缩格式设置了`snappy`应该是 snappy.parquet 结尾的,为什么有部分不是以这个结尾的

### others

* 确定流程 调研 -> 原型 -> 客户确认 -> 反馈样式 -> UI -> UI原型图 -> 客户确认 -> 前后端 (客户总觉得差不多)* 是否要客户签名讨论(之前莘俊说签名可能难看点)
* 三大队
  * 三大队 管控人员状态 管控历史状态 看看能不能 我们直接从我们的数据库中得到
* 电子笔录修改
  * `<br/> -> <p></p>` 最外层用 `<div></div>`
* 数据匹配
  * 和PGIS网吧酒店进行匹配
* Es copy_to stroes
  * 效率
  * 空间
  * 高亮
* mysql
  * 用户权限切换
  * 更换一个更加保密的密码
* 电子相册
* dz_route_treatment  java.lang.ArrayIndexOutOfBoundsException
* Es mapping 更新跑一下
* yarn内容一直跑不满
* x 整理一下代码 删除无用的代码
* x 合并_dev和drug_monitor
* x 重跑NIS和NCO的增量同步数据
  * x nis sd
  * x nis xd
  * x nco seize
  * x nco treatment
* x 落后了一天
* 查看hdfs中每个表的大小
  * 看看能不能优化一下,减少磁盘容量