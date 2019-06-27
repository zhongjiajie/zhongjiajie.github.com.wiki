# todo

## personal

### 博客

* 写一篇小结 总结近期的开源情况
* 写一篇 Airflow sla timeout 的文章

### content

* python-collection: Counter
* git revert
* airflow.md 将创建connection variables pool持续化到DAG中 将代码从ga网中拿出来
* airflow dingding hook 最新版 不用修改源码 1.10.3 开箱即用
* docker-multi-stage
* 数据结构和算法
* 某一次面试题
  * 浏览器的一个请求从发送到返回都经历了什么,讲的越详细越好
    * 浏览器的一个请求从发送到返回都经历了什么
  * py:可变对象不可变对象区别、 Python 垃圾回收机制之类的题目
  * [两个队列模拟栈](http://kubicode.me/2015/07/30/Algorithm/Queue-Stack/)
  * 记得让手写了快排,然后 Python 相关基础知识,一些 LeetCode 题,tcp 相关知识,epoll 服务模型、tornado 的一些原理 （ 可以看博主之前文章 tornado ioloop 分析 ）数据库知识 （ 坦白掌握不多 ）末尾问了下二分查找,一面就过了。
  * 然后 hash 表又问了冲突解决方案,主要是拉链法和进位法
  * 不过也算是答到了点子上,也就算过了。回去后特意看了看,缓存失效的解决方案,感兴趣的同学自行搜索 “缓存重建”。
  * 单链表逆置的题目
* 相关库
  * pickle
  * argparse
  * from collections import Counter
  * @property
  * from __future__ import print_function
  * from string import Template
  * @property @abstractmethod
* top sort by cpu
* python一些值得研究的模块:
  * [python-pexpect](https://github.com/pexpect/pexpect): Pexpect is a Pure Python Expect-like module
  * [python-paramiko](https://github.com/paramiko/paramiko): Python SSH module
* python queue 与 multiprocessing
* python高阶函数-map-reduce-filter-lamda
* python-json
* python-fnmatch
* sql in vs exists
* mac怎么使用键盘控制 don't save
* python-mypy
* vscode插件

### format

* Es-test remove
* DBS/Oracle很多错误提醒
* dbs/mysql: [1][7][9][11]的链接
* Oracle.md
* 修改wiki格式
  * java
  * 将python-功能实现切出来,FAQ和功能实现合并
  * Oracle修改一下

### 开源相关

#### Datax

* datax兼容Python3和Python2
* Es
  * datax Es 支持自定义日期类型
* HDFS
  * 支持 parquet 文件读写
  * 支持文件 overwrite 方式写入
  * 不存在就创建分区
* 日志
  * 日志可配置,可以调节减少日志文件,只输出错误的日志文件情况

#### Airflow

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

* [是否需要在FAQ中加入这个说明](https://apache-airflow.slack.com/archives/DCUN3EFFZ/p1557199957000100)
* 问下各位大佬，subdagoperator 里面所有的子任务都跑同一个worker上，这个是什么原理
* DAG触发DAG:
  * sensor有个比较大的问题就是你无法确认上游什么时候跑完
  * 我的做法是上游成功跑完主动去触发下游，而不是下游通过条件被动去判断上游是否成功完成
  * 主要就是要创建一个存储DAG关系的表
  * 然后能够通过API或者命令行去触发DAG
  * 最后就是在models表加上判断上游逻辑以及触发DAG逻辑
  * 对，最好是有两张表，一张表存储DAG属性及关系，一张表存储DAG下的任务属性及关系，这两张表对后期二开很有帮助

##### replace imp to importlib

```sh
[31m   [31m[1m[31mAssertionError[0m[0m[31m: [0m[31mFalse != True : dag "master.opSubdag_0" should have been found after processing dag "master"[0m
[31m   -------------------- >> begin captured logging << --------------------[0m
[31m   airflow.models.dagbag.DagBag: INFO: Filling up the DagBag from /tmp/tmpruac5lff[0m
[31m   airflow.models.dagbag.DagBag: ERROR: Failed to import: /tmp/tmphat5prut[0m
[31m   Traceback (most recent call last):[0m
[31m     File "/app/airflow/models/dagbag.py", line 197, in process_file[0m
[31m       mod = importlib.util.module_from_spec(spec)[0m
[31m     File "<frozen importlib._bootstrap>", line 574, in module_from_spec[0m
[31m   AttributeError: 'NoneType' object has no attribute 'loader'[0m
[31m   airflow.models.dagbag.DagBag: INFO: validating master.opSubdag_0[0m
[31m   --------------------- >> end captured logging << ---------------------[0m
```

## work

### 平台交接

* spark1 spark2 的区别
* spark 和 hive 的关系
* Ambari 怎么安装新的组件
* spark total memory怎么计算? driver + executor?
* [spark on yarn configure](https://spark.apache.org/docs/1.6.1/running-on-yarn.html#spark-properties)
  * spark.driver.memory 可以删除? spark.yarn.am.memory
  * spark.yarn.jar
* STS向yarn申请资源的时候平衡在多台机器上
* spark thrift server检测失败后自动重启
* 文件类型设置了`parquet`,压缩格式设置了`snappy`应该是 snappy.parquet 结尾的,为什么有部分不是以这个结尾的
* spark sql写法
  * 链接hive ， jdbc连接去 写语句
  * 就是大佬之前说过的 enablehivesupport， 使用sparksession去 写sql

### others

* 三大队
  * 三大队 管控人员状态 管控历史状态 看看能不能 我们直接从我们的数据库中得到
* 电子笔录修改
  * `<br/> -> <p></p>` 最外层用 `<div></div>`
* 数据匹配
  * 和PGIS网吧酒店进行匹配
* mysql
  * 用户权限切换
  * 更换一个更加保密的密码
* 修改成每天增量
  * 检查Es版的数据和之前的数据能否对应上
    * 人员轨迹
    * 人员通话
    * 案时间
    * 近期查处人员
  * Es mapping 更新跑一下
    * 重新导入Es
* yarn内容一直跑不满
  * 不要申请了executor但是不怎么运行程序
* HDFS中存在不必要文件
  * hive相关配置设置在 spark-hive-site-override
    * hive.exec.dynamic.partition.mode
    * hive.exec.max.dynamic.partitions
    * hive.exec.max.dynamic.partitions.pernode
* PGIS
  * 边界图: 先自己生成一个矢量图,然后调用[dynamiclayer](https://developers.arcgis.com/javascript/latest/sample-code/layers-custom-dynamiclayer/index.html)的服务
    * 放大到一点级别后显示派出所名称
  * 打点是分批打点,多次遍历
  * 图形的调研:
    * 色块图: [ClassBreaksRenderer](https://developers.arcgis.com/javascript/latest/api-reference/esri-renderers-ClassBreaksRenderer.html)
    * 密点图: [DotDensityRenderer](https://developers.arcgis.com/javascript/latest/api-reference/esri-renderers-DotDensityRenderer.html)
* 原型确定
  * 什么系统 什么表 什么数据
  * 为什么不可以把公式写到原型 后面原型一定要将公式写到都应的页面中的
  * 吸毒人员管控 -> 三大队
  * 国家毒情监测指数指标
    * 毒品价格变化率: 是指指定的毒品还是全部的毒品
    * 毒情泛滥程度,调查问卷: 不确定有没有数据(要先看看),然后提供录入功能
* 数据相关
  * 毒情街镇一级数据增加各个街镇的值
* 代码相关
  * `!= null` -> `Object.isnull(obj)`
  * 毒情要不要显示当前没有发布的值
* 需求讨论
  * 重点位置推荐
    * 这个是做成什么样的
  * 毒情监测
    * -------------------------
    * 市一级
      * 能不能右侧栏
    * 区一级折线图
      * 要不要右侧栏
    * -------------------------
    * 区一级
      * 柱状图图形怎么显示, 要有一个默认的区
      * 区块图是不是仅显示自己区的内容
      * 得分明细是不是显示全市全部行政区的得分
      * 区一级管理员能不能修改发布毒情分,我觉得应该不能
      * 区一级区块图显示的仅仅是自己区的数据? 这样好像不太好看
      * 占比图
        * 真的不知道什么意思
        * 占比图为什么是折线?
        * 众座标是显示某一个区占广州市的比值
    * 市一级毒情分
      * 市一级毒情分: 发布的和未发布的是什么关系, 个人觉得最新的毒情分 = 已发布 + 未发布毒情分
    * 街镇一级
      * 折线显示什么? 全区的? 不然和区一级冲突
      * 得分审计和权重设置
    * 数据发布功能是怎么样的
      * 用户只能看到发布后的数据? 那谁来审核数据? 审核的过程是怎么样的?
      * 我建议还是新弄一个页面专门用来审核
      * 要有一个审核提醒功能,提醒用户已经到了月份了,但是管理员还没有审核系统
  * 登录模块
    * 看看什么时候和他们拿登录模块信息, 要试验一下是否能登录了
* 明天开会
  * 重点推荐莫过
    * 莫过说很多的点都没有确定
  * 开发一个**新功能**之前先讨论 减少重复操作
  * 前端工作流的问题 -> 我们的工作流大概怎么用 -> 怎么部署
* ftp乱码
* 页面
  * 默认收起右侧栏
* [x] 之前的机器要撤走了,确认之前的版本都在现在的机器上
* [x] 重构毒情监测模块
* [x] 登录时返回对应的行政区
* [x] 后端代码也增加release分支用于存放最新的代码
* [x] 区一级 街镇一级需要接收行政区的传值
* [x] 毒情监测区一级 街镇一级增加対非广州市管理员用户的权限限制
* [ ] 毒情监测首页写对应的api
* [x] 旧的雷达图API
* [ ] 数据发布引发了很多不必要的bug 需要讨论一下怎么处理
* [x] 协调公司文件打印
* [x] 街镇一级柱状图有排序相反了
* [ ] 沃裕接口相关
  * [ ] 时间段是使用`#`号的
  * [ ] 返回的 hashmap 名称和 echarts 不一样
  * [ ] 返回的 EsResultInfo.Data 不是具体的对象, 没有 get set 方法

### 要和俊哥商量的需求

#### 毒情监测

* 市一级 区一级 折线图是否要选择年月 如果要选择年月的话是不是应该只显示选择的年月 而不是12个月
* 折线图是怎么一个逻辑

### 初验之后的工作

#### 首页

* 前端重新设计对应的接口样式,直接使用数据
