# airflow

## 依赖关系

* 最原始的方式`task.set_upstream(task1); task.set_downstream(task2)`
* 位操作方式,airflow1.8之后`task >> task1; task << task1; task >> task1 << task2`
* `chain`链接方式`from airflow.utils.helpers import chain; chain(task, task1, task2)`
* 一对多的链接关系:`group = [task1, task2, task3]; task.set_downstream(group)`
* 多对一的链接关系:`group = [task1, task2, task3]; task.set_upstream(group)`
* 多对多的笛卡尔积:`import itertools;import airflow.utils.helper.chain;group_a=[task1, task2, task3];group_b=[task4, task5];for pair in itertools.product(group_a, group_b): chain(*pair)`
* 通过列表解析生成task并通过chain进行链接:`ds_true = [DummyOperator(task_id='true_' + str(i), dag=dag) for i in [1, 2]];airflow.utils.helpers.chain(cond_true, *ds_true)`

## 时间相关

* airflow内置了部分时间相关的参数,如`'{{ ds }}'`代表运行的时间,`'{{ yesterday_ds }}'`运行时间昨天的日期
* 通过`macros.ds_add`将内置时间进行计算`'{{ macros.ds_add(ds, 1) }}'`
* 获取运行日期同时改变成特殊的时间`some_command.sh {{ execution_date.replace(day=1) }}`,通过`replace`完成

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

## tmp

* airflow创建用户

```python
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

## Ref

* [Deferred DAG assignment breaks with default_args][1]
* [ariflow date error][2]
* [解密 Airbnb 的数据流编程神器：Airflow 中的技巧和陷阱][3]
* [DockOne微信分享（一四七）：瓜子云的任务调度系统][4]
* [Get started developing workflows with Apache Airflow][5]
* [has usage of @once for scheduler interval changed in v1.9][6]

[1]: https://issues.apache.org/jira/browse/AIRFLOW-733
[2]: https://stackoverflow.com/questions/52176131/airflow-date-error-dag-normalize-schedule-typeerror
[3]: https://segmentfault.com/a/1190000005078547
[4]: http://dockone.io/article/2845
[5]: http://michal.karzynski.pl/blog/2017/03/19/developing-workflows-with-apache-airflow/
[6]: https://stackoverflow.com/a/48752253/7152658