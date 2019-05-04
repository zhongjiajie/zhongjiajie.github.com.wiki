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
github search: https://www.zhihu.com/question/20026151/answer/634179280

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

## work

* 确定流程 调研 -> 原型 -> 客户确认 -> 反馈样式 -> UI -> UI原型图 -> 客户确认 -> 前后端 (客户总觉得差不多)* 是否要客户签名讨论(之前莘俊说签名可能难看点)
* 三大队
  * 三大队 管控人员状态 管控历史状态 看看能不能 我们直接从我们的数据库中得到
* 电子笔录修改
  * <br/> -> <p></p> 最外层用 <div></div>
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
* 同步的时候同步每天数据条数

## tomorrow

* x wj相关的表是通过关联"日志采集表得到采集日期",关联的主键是"id"
  * x sms的表是因为那边没有推送数据过来
* NIS建表语句的表结构修改