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
* kerberos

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
* 在使用 airflow 过程中也发现了一些缺点，主要集中在 web UI 上，在这先列出一些：
  * 官方文档上说 dag run 对象表示一个 dag 的执行，在 web UI 上直接创建这个并没有什么用， 无论选成哪种状态，似乎 scheduler 并没有轮询到这个
  * webserver 启动时无法指定 subdir，这导致它的 dags 显示非常混乱，有时候可以显示不在 airflow_home下的 dag， 有时候又消失了
  * web UI 在子图中，点查看 Code 会抛异常
  * web UI 在 dag run 下，无法修改状态，会报 CSRF token missing
  * 无法在 web UI 下新启之前没跑过的任务（可以重跑之前完成的任务），只能通过打开任务让它自己去跑
  * Mark success 链接对于子任务不起作用，会报 404 lots of circles 的错误
  * Task Instances 无法对单列进行排序，总是先按状态排序，再排 dag_id等等
* 加入FAQ?: http://morefreeze.github.io/2017/10/airflow-priority_weight.html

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

##### d3居中,DAG点进去并不是居中的

@深圳-老夫华发 这个问题我也有发现了, 但是现在还没有时间搞他, 如果你有什么进展的话可以通知下我么?
居中么？
我刚刚找了下d3.js
应该也是可以实现的
就是我获取到的高度都是auto
d3.select("svg g#dig").transition().duration(10000).attr("transform","translate("+x+","+(y)/2+")");
中间的.duration(10000)可以不加
那个只是为了看出变换效果

##### 导入导出connection

https://github.com/puckel/docker-airflow/issues/323

##### dbapi hook mysql 使用多个sql的时候会报错

`_mysql_exceptions.ProgrammingError: (2014, "Commands out of sync; you can't tun this command now")` 应该是两个sql是有关联的,下一个sql的表由上一个sql生成,这样的话两个

#### HUE

导出记录的数量不对(HUE版本3.12.0)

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
* 开发一个**新功能**之前先讨论 减少重复操作
* 前端工作流的问题 -> 我们的工作流大概怎么用 -> 怎么部署
* ftp乱码
* 页面
  * 默认收起右侧栏

## 急急急

* 监测 发现异常 慢慢找到异常 锁定异常原因(位置 人)
* 防止异常 每天查看 定期检查异常

### 数据

* NIS还没有给最新的接口
* 协调管理处 -> 管控吸毒人员(尽快恢复) -> 数据不能更新
* 毒情标准化(还是说不弄先,等待看看有没有进一步的需求)
  * 判断下: 如果是空看是否有 毒 字
* 协调处需要旅业网吧的数据,需要的频率更高
* 维护目前已有的数据
  * 让unitttest可以跑正确,不会报错
  * 让Es的数据可以更新
  * 摆脱部分数据要放在Mysql的情况
  * 然后再增加新的数据源
  * 通话的数据有问题,字段值对错了

### 全局

* (!!!!!!!!!)服务器部署后页面挂了,只有本地能
* 保留小数点问题(俊哥要问一下)我们先保留两位小数
* 返回跳到一个新tab(**这个功能好像不太友好,内部需要讨论一下**)
* 地图
  * [x] 地图柱状图可以收起类:
    * 不会弹回来
  * [x] 热力图渲染效果改变
    * 最后的版本还没有部署
* [x] 饼图换用新的颜色
* [x] 统计报表下载后白色底
  * [x] 设计一下下载之后看看好不好看
* 演示的时候浏览器崩溃了,看看是机器的问题还是我们打开了很多的tab导致资源用尽的问题
* (自己想的)第三周之后的工作
  * 拿pki作为登录凭证,第二周要和俊哥跟进一下
  * (最后)角色管理中角色限制管理员和普通用户: 只有管理员才能修改 录入 删除数据,普通用户只能查看

### 首页

* 动态首页(初验之前)
  * (自己想的)界面刷新的时候时间统一?或者大部分统一
  * (自己想的)毒情月度增量两个样式轮询(增加+增量 增量+增量)
  * 广州市概况->放到左边轮询放在一个固定地方
  * (自己想的)排名头几名是gif会旋转
  * (自己想的)感知数据变化两个轮询(总量 昨天(近一周)(近一月)增量 看哪个时间数字比较好看)
  * (自己想的)饼图在别的刷新的时候也刷新一下
* 页面组件没有对齐(得分小一点 或者左边大一点)

### 毒情监测

* 全局
  * 增加监测模块的描述规则,找地方放对应的统计规则 不确定有多少,最好给一个(?)给他点
  * 雷达图
    * 到了某个指标只看这个指标的值
  * 时间选择后给一个确定按钮
* 市区街镇共有
  * 得分明细
    * 数据和得分要使用不相同的颜色
    * 表头调整下分好一点
    * 数据下钻
      * 预警数: 身份证
      * 查处数: 身份证 时间
      * 110: 使用标准化的(俊哥的excel)
      * 情报 协查: 调到线索编号 创建时间
      * 跨区制毒工厂.窝点:
        * 最好数据对接 不要导入
          * 如果录入: 要提供导入excel以及直接录入的情况
        * 允许查看具体的工厂窝点信息
    * 时间对比中去年数据情况
      * 默认显示去年全年(12个月)的
* 国家城市毒情36个重点城市
  * 人口相关问题,按照公布的数据为准,每月手工录入一次
  * 去除部分指标的换行
* 国家 36个重点区域(待确定)
  * 一个方面是将下发的数据进行更新
  * 另一个方面是在通报之前先看看自己的情况 然后和通报后的情况进行对比
* 区一级
  * 占比图太乱,解决一下怎么实现,用百分号中两位小数
  * 得分明细和市一级一样
* 街镇一级
  * 柱状图 区块图 得分明细 隐藏"派出所"选项
  * 现在就要做成三个大维度的<!!!>
  * 使用俊哥的表(excel), 40% 30% 30%
* 查处数的数据使用案件文书里面
  * 0607: 刑事犯罪 用文书里面的
  * 吸毒: 社会化管控的人 查获? 吸毒的人员
  * 案件编号不一样就行

### 轨迹分析

* 人员轨迹
  * 感知人群
    * 增加时间段选择
    * 需要修改展现方式
      * 柱状图改为: 默认显示topN省排名,点击某个省显示topN市排名(弹框)
      * 需要的维度: 年龄 性别 涉毒性质
    * 感知人群分析: 广州->全国 别的地方抓到广州的人
  * 网吧 出住屋 火车站 飞机 客运站(??)这个飞机客运站是用来干什么的
* 人员通话
  * 色块图长得颜色差不多
* 管控吸毒人员分析
  * 重命名 -> 要素管控分析
  * 管控吸毒人员分布
    * 当前管控单位 很多管控单位 不确定是使用什么值
  * 污水监测是否要做

### 重点推荐

* 全局
  * (自己想的)上了地图打点之后可以让他叠加热力图图层
* 涉毒重点位置预警
  * 有选择框就不能框选
  * 没有数据的时候会报错
  * 数据不太对,和地区推荐不太一样(按照道理应该是一样的)
  * (可能是下一个项目的机会)
    * 将画的图形保存到数据库,下次直接调用保存的图
    * 点一个点,输入一个半径找附近的轨迹(或者在画圆的时候给出具体的半径长度)
  * 画的图形
    * 圆形(实验性 初验之后尝试(现在先不做) 或者先用多边形的样式解决(现在做))

### 常用工具

* 重命名
  * 权重配置管理 -> 权重配置
  * 常用工具重命名成 -> 智能工具
* 话单分析
  * 本质是提供
    * 时间分析
    * 空间分析
    * (这个俊哥想要这次要 看看能不能假装在弄然后弄不出来)时空分析: 将通话时间连成通话轨迹(限定点的数量不要显示过于混乱 50个)
  * [x] 时间选择问题
    * [ ] HH:MM:SS 跨天时间也要处理
  * 如果选择时间段 HH:mi:ss - HH:mi:ss,对端 次数最多 时长最长
    * [x] 基站按时间排序(是全局还是当前页面)
  * 对端分析:
    * 多少次 号码 身份证?(昵称)
    * NIS人机对应关系 蛛网人机对应关系(现在就要做)
      * (钟嘉杰)通过蛛网和NIS(可能的对端)分析出对端,然后增加一个对端分析,显示姓名或者昵称(实时找,因为实时录入),这两个数据源是确定的,别的凡是有电话的都拿出来,增加一个电话来源的分析
  * (自己想的)点击整个话单都可以 而不是白色框框
  * 数据
    * 对端人次数有误
    * 通话次数量有误
    * 导入话单后增加一个通话总次数
  * 不需要录入经纬度
    * 要看下怎么关联(放mysql)加多一个逻辑从mysql经纬度和基站
* 全文检索
  * 点击enter返回了首页

### tmp

首页
  * [ ] 总量有错误
  * [ ] 链接服务器失败
近期查处
  * [ ] 人数和人次反了
  * [ ] 去掉NIS
  * 吸毒人员(2019年数据少了很多)
重点推荐: 人员总量有错误(超过了365次)
* [ ] 自选人员类型: 饼图有误(不能自选)
* [ ] 首页: 感知的人数按月划分,每月的增量
案事件: 感知案件类型(省警综 + 社会化管控)  涉毒性质
人员感知:
  * 贵州 遵义 为什么这么少人

### 系统管理

* 维度管理
  * 基站经纬度对应关系

## 要和俊哥商量的需求

### 毒情监测

* 市一级 区一级 折线图是否要选择年月 如果要选择年月的话是不是应该只显示选择的年月 而不是12个月
* 数据下载功能
