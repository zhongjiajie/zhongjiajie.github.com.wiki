# todo

## personal

2015年 mbp 15-inch 8755电池容量 92%=8054 95%=8317
2015年 mbp 13-inch 6559电池容量 90%=5903 92%=6034 95%=6231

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
* top sort by cpu
* python一些值得研究的模块:
  * [python-pexpect](https://github.com/pexpect/pexpect): Pexpect is a Pure Python Expect-like module
  * [python-paramiko](https://github.com/paramiko/paramiko): Python SSH module

java linux先跳过
将python-功能实现切出来,FAQ和功能实现合并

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
* spark total memory怎么计算? driver + executor?
* https://spark.apache.org/docs/1.6.1/running-on-yarn.html#spark-properties
  * spark.driver.memory 可以删除? spark.yarn.am.memory
  * spark.yarn.jar
* STS向yarn申请资源的时候平衡在多台机器上
* spark thrift server检测失败后自动重启
* 文件类型设置了`parquet`,压缩格式设置了`snappy`应该是 snappy.parquet 结尾的,为什么有部分不是以这个结尾的
* spark sql写法
  * 链接hive ， jdbc连接去 写语句
  * 就是大佬之前说过的 enablehivesupport， 使用sparksession去 写sql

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
* 修改成每天增量
  * 检查Es版的数据和之前的数据能否对应上
    * 人员轨迹
    * 人员通话
    * 案时间
    * 近期查处人员
  * Es mapping 更新跑一下
    * 重新导入Es
* yarn内容一直跑不满
  * x 动态executor
  * 不要申请了executor但是不怎么运行程序
* HDFS中存在不必要文件
  * hive相关配置设置在 spark-hive-site-override
    * hive.exec.dynamic.partition.mode
    * hive.exec.max.dynamic.partitions
    * hive.exec.max.dynamic.partitions.pernode
* 内网部署 npm gradle 源
* x Es好像变慢了
  * x 沃裕说正常 要看看以后上生产后怎么优化
* PGIS
  * 边界图: 先自己生成一个矢量图,然后调用[dynamiclayer](https://developers.arcgis.com/javascript/latest/sample-code/layers-custom-dynamiclayer/index.html)的服务
    * 放大到一点级别后显示派出所名称
  * 打点是分批打点,多次遍历
  * 图形的调研:
    * 色块图: [ClassBreaksRenderer](https://developers.arcgis.com/javascript/latest/api-reference/esri-renderers-ClassBreaksRenderer.html)
    * 密点图: [DotDensityRenderer](https://developers.arcgis.com/javascript/latest/api-reference/esri-renderers-DotDensityRenderer.html)
* Ambari怎么导出/导入配置信息
* 毒情要不要显示当前没有发布的值
* 毒情监测毒情得分重构
* `!= null` -> `Object.isnull(obj)`
* 强哥临时任务