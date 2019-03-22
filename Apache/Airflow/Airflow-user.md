# Airflow-user

You need to take care of when you use Apache Airflow in daily work.

## 依赖关系

* 最原始的方式`task.set_upstream(task1); task.set_downstream(task2)`
* 位操作方式,airflow1.8之后`task >> task1; task << task1; task >> task1 << task2`
* `chain`链接方式`from airflow.utils.helpers import chain; chain(task, task1, task2)`
* 一对多的链接关系:`group = [task1, task2, task3]; task.set_downstream(group);`
* 多对一的链接关系:`group = [task1, task2, task3]; task.set_upstream(group)`
  * DAG的位操作符号可以提供更多的功能: `t1 >> [t2, t3] >> t4`已经能被支持了
* 多对多的笛卡尔积:`import itertools;import airflow.utils.helper.chain;group_a=[task1, task2, task3];group_b=[task4, task5];for pair in itertools.product(group_a, group_b): chain(*pair)`
  * `airflow.utils.helper.cross_downstream([t1, t2, t3], [t4, t5, t6])`
* 通过列表解析生成task并通过chain进行链接:`ds_true = [DummyOperator(task_id='true_' + str(i), dag=dag) for i in [1, 2]];airflow.utils.helpers.chain(cond_true, *ds_true)`
* 使用`BranchPythonOperator`算子,如果有一个任务无论那一个branch运行之后总要运行一个的,可以通过`TriggerRule.ONE_SUCCESS`设置实现.例如[例子][11]A是`BranchPythonOperator`,一个分支运行B,另一个分支运行C,同时B->C,这时可以在C中设置`TriggerRule.ONE_SUCCESS`.以前我总认为一个该[这样][12]实现,会多个两个算子

## 时间相关

* airflow内置了部分时间相关的参数,如`'{{ ds }}'`代表运行的时间,`'{{ yesterday_ds }}'`运行时间昨天的日期
* 通过`macros.ds_add`将内置时间进行计算`'{{ macros.ds_add(ds, 1) }}'`
* 获取运行日期同时改变成特殊的时间`some_command.sh {{ execution_date.replace(day=1) }}`,通过`replace`完成

## 将创建connection variables pool持续化到DAG中

目前创建connection variables pool只能通过命令行一个个参数传值,或者通过UI界面进行创建(后续可能会提交PR).有一个方式是用过DAG创建[类似于][18]

## NOTE

* 了解airflow内部的变量,以免自定义函数中变量名和内置变量名冲突,如同[ariflow date error][2]中的原因,就是因为子自定义的Operator中定义了一个`start_date`变量,并把变量声明成`template_fields`,会导致错误
* airflow创建及调试的顺序：`上传DAG文件 -> 检测语法有没有错误python <文件名> -> airflow test DAG_ID TASK_ID execute_date`

## quick tips

* **Ad Hoc Query**模块中，用hive的快速查询要用conn_type为`hiveserver2`的链接

* [default_args参数中包含延迟的任务会报错][1]
* airflow schedule_interval设置了`@once`之后dag一直hung,是因为`airflow.cfg`中的`catchup_by_default`设为了True,或者DAG默认参数设为了True,解决上面的问题,只要设置会正确值重启就可.[has usage of @once for scheduler interval changed in v1.9][6]

## 资源限制

* 对dag运行实例的限制:在`airflow.cfg`限制`dag_concurrency`,或者在DAG中限制`airflow.DAG(concurrency=<num>)`
* 通过`pool`限制一类资源的个数,设置了`pool`之后可以在每个task中限制operator中限制共有资源的运行个数,设置了同一个pool的task不会查过pool的`slots`数量
* 设置task的并行数量`task_concurrency`可以设置opeartor实例城task的数量,会<=`task_concurrency`
* 从上面可以看出通过`pool`和`task_concurrency`可以完成资源种数及单个资源实例数的限制

## 部分operator

* `BranchPythonOperator`:通过python函数设定分支,将返回值作为对应的task_id

## docker-airflow

使用的镜像是[puckel/docker-airflow][7],这个镜像维护人的热度不高,且[airflow官方的docker][8]进行进行,后期可能会不使用这个版本.下面说明他可能存在的问题

* 将数据库从postgresql切换到mysql:按照airflow官网的方式直接增加`AIRFLOW__CORE__SQL_ALCHEMY_CONN`变量没有效果,因为这个repo的`scripts/entrypoint.sh`有一句`AIRFLOW__CORE__SQL_ALCHEMY_CONN="postgresql+psycopg2://$POSTGRES_USER:$POSTGRES_PASSWORD@$POSTGRES_HOST:$POSTGRES_PORT/$POSTGRES_DB"`指定了数据库的类型和链接信息,即使你在docker-compose指定了`AIRFLOW__CORE__SQL_ALCHEMY_CONN`也会被`scripts/entrypoint.sh`覆盖掉,目前比较可取的方法灵感来自是[这个issue的答案][10],将`AIRFLOW__CORE__SQL_ALCHEMY_CONN="postgresql+psycopg2://$POSTGRES_USER:$POSTGRES_PASSWORD@$POSTGRES_HOST:$POSTGRES_PORT/$POSTGRES_DB"`改成`: "${AIRFLOW__CORE__SQL_ALCHEMY_CONN:="postgresql+psycopg2://$POSTGRES_USER:$POSTGRES_PASSWORD@$POSTGRES_HOST:$POSTGRES_PORT/$POSTGRES_DB"}"`

## Airflow-github相关

### PR相关

* 任何涉及代码的修改都应该创建一个jira ticket: 因为release的过程是以jira ticket为依据通过cherry-pick的方式从master中挑选出需要release的内容,如果jira中没有ticket这个修改就不会被release下一个版本中,[详情可见][13]
* up to 2019-01-28,CI test还是会无缘无故的报错,[目前还没有人有空解决这个问题][14]
* 新建PR写代码的时候应该参照相似的模块的写法,但是也要理解这个写法的目的,不能为了仿照而仿照,如[这个][15]这多设计的不合理是应该更早的时候发现的,不要submit之后浪费PMC成员的时间
* 在PR的过程中如果遇到了一个新的bug,就要考虑能不能把这个bug放在同一个PR里面,如果不能就要单独起一个jira ticket和PR完成[这个操作][16]
* 如果只是修改文档,可以在commit信息加入`[ci skip]`帮助ASF省钱[这个PR][17]中有相关的解答

## tmp

* airflow创建用户

```py
import airflow
from airflow import models, settings
from airflow.contrib.auth.backends.password_auth import PasswordUser
user = PasswordUser(models.User())
user.username = 'new_user_name'
user.email = 'new_user_email@example.com'
user.password = 'set_the_password'
session = settings.Session()
session.add(user)
session.commit()
session.close()
exit()
```

* [DockOne微信分享（一四七）：瓜子云的任务调度系统][4]: 将airflow迁移到k8s上面的思路及主要解决的问题.借助Kubernetes的自动扩展，集群资源统一管理
* 非常有用,[Get started developing workflows with Apache Airflow][5]: install, start, DAG, first Operator, plugin, Debugg Operator, **airflow debug with Ipython.embed**, airflow debug with Pycharm, Sensor and it poke function,
* [如何部署一个健壮的 apache-airflow 调度系统][19]
* [阿里基于Airflow开发的调度系统maat][20]

## Ref

* [Deferred DAG assignment breaks with default_args][1]
* [ariflow date error][2]
* [解密 Airbnb 的数据流编程神器：Airflow 中的技巧和陷阱][3]
* [DockOne微信分享（一四七）：瓜子云的任务调度系统][4]
* [Get started developing workflows with Apache Airflow][5]
* [has usage of @once for scheduler interval changed in v1.9][6]
* [puckel/docker-airflow][7]
* [airflow-pr-Add official dockerfile][8]
* [puckel/docker-airflow issue Example utilizing RDS or other external Postgres instance][9]
* [puckel/docker-airflow issue non-postgres result_backed is overridden by hardcoded values in entrypoint.sh][10]

[1]: https://issues.apache.org/jira/browse/AIRFLOW-733
[2]: https://stackoverflow.com/questions/52176131/airflow-date-error-dag-normalize-schedule-typeerror
[3]: https://segmentfault.com/a/1190000005078547
[4]: http://dockone.io/article/2845
[5]: http://michal.karzynski.pl/blog/2017/03/19/developing-workflows-with-apache-airflow/
[6]: https://stackoverflow.com/a/48752253/7152658
[7]: https://github.com/puckel/docker-airflow
[8]: https://github.com/apache/airflow/pull/4483
[9]: https://github.com/puckel/docker-airflow/issues/149
[10]: https://github.com/puckel/docker-airflow/issues/286#issuecomment-450521949
[11]: https://github.com/puckel/docker-airflow/issues/301#issuecomment-457076168
[12]: https://github.com/puckel/docker-airflow/issues/301#issuecomment-457058866
[13]: https://github.com/apache/airflow/pull/4585#issuecomment-457515400
[14]: https://github.com/apache/airflow/pull/4584#issuecomment-457566616
[15]: https://github.com/apache/airflow/pull/4584
[16]: https://github.com/apache/airflow/pull/4584#discussion_r250979010
[17]: https://github.com/apache/airflow/pull/4747#issuecomment-465920636
[18]: https://github.com/puckel/docker-airflow/issues/323
[19]: https://www.jianshu.com/p/2ecef979c606
[20]: https://102.alibaba.com/detail?id=172