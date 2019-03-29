# Airflow-contrib

You need to take care of when you contribution to Apache Airflow.

## email

* email 列表进行讨论提交vote,只有PMC成员才能在提交投票的时候选择是否(binding),社区成员只能选择(non-binding)

## 项目相关

* 建议: 设置邮箱收件形式,以对话形式显示邮件列表
* 如果涉及较大的代码改动,应该想发邮箱给社区讨论,讨论成功后再进行代码修改
* 如果改动不大,就要先想之前的人为什么要这样写,在项目和使用者的角度考虑这个更改会带来什么样弊端影响[PR-4933][10]
* 不要改动和该jira ticket无关的内容,尽量保持修改的内容都是jira ticket中的内容,如果修改时发现了别的问题,可以新建一个jira ticket解决这个内容,或者修改jira ticket的内容对应该次内容
* 别人review了代码之后,如果有suggest可以将suggest接受,Airflow允许`git push -f`
* 如果Jira ticket重复了,应该使用较早之前的作为PR的依据并关掉新建的ticket(减少维护者的压力),因为别人可能一直在等到修复这个工作(或者这个feature)
* merge了PR之后,一般是committer将PR对应的jira ticket设置成解决的状态,但是如果committer忘记了设置也可以自己设置,但是一定要记得设置**Fix Version field**[PR-4966][19]

## code

### 全局

* [minor changes no need for JIRA ticket][1]: just doc change or python docstring change
* 日志使用`self.log('%s', var)`而不是`format`或者`f-string`: [PR-3980][6]
* 不建议在constructor中写`get_connection`,会带来性能问题: [comment-PR-4903][7]
* 想要实现一个功能尽量使用一个方式.如果有很多不同的途径实现同一个功能可能会引起不必要的疑问: [Support list tasks as upstream in chain][8]
* 对于Fix任何代码,尽量都要增加单元测试,为了让别人重构时能够更好的测试,连[log都可以增加测试][2]
* 如果文档引用了大段代码,应该将代码放到example,然后在文档中用链接的方式引用代码
* 写代码时候要和项目尽量统一,但是不能一味和别人一样,要知道这样写的原因,看看有没有改进的空间,不然会出现[类似这样][3]的低级代码
* 函数/方法`remove`和`deprecated`的不同,`remove`是将函数从代码中移除,`deprecated`是函数还在代码中存在,但是调用的时候给使用者一个`warning`

### ci

* 如果ci测试中有部分package不能impoert就要看看`setup.py`的`devel_all`中是否存在,因为项目的`devel_ci=devel_all`先安装了包然后在测试test的代码

### doc/docstring

* 如果只是修改文档,可以在commit信息增加`[ci skip]`跳过CI测试,帮助ASF省钱[PR-4747][17].但是要确保你修改的doc部分不会引起`./doc/build.sh`报错.否则会出现[PR-4897][18]
* 如果有新加的hook/operator,需要在`airflow/docs/code.rst`对应的位置增加说明,让API文档自动生成.最好也要在`airflow/docs/howto`中增加该hook/operator的说明
* 对于`UPDATING.md`的修改,只记录在`## master`section后面就行,不要写明具体的update版本,因为release是PMC/committer通过cherry-pick到release分支的.[PR-4940][9]
* 函数或者方法的docstring是通过sphinx进行渲染的,渲染的时候对docstring的缩进有要求,可是使用`./docs/build.sh`以及`./docs/start_doc_server.sh`查看文档的渲染[PR-4895][12].如果有文档的修改都建议先在本地查看文档的渲染是否正确.运行`./docs/build.sh`的时候会将失败的docstring抛出,这是要记得查看
* 如果docstring是一个列表的形式,如list of str,应该使用`list[str]`而不是`list of str`,因为sphinx能够渲染`list[str]`样式[PR-4895][20]

### test

* 如果引用了extra package,在单元测试的时候可以使用`try/except ImportError`以及作用在class上的`@unittest.skipIf`跳过单元测试
* 增加功能或者修复bug的时候要看看是否缺少单元测试和文档,如果缺少则需要补充相应的

### bin

### utils

* `airflow initdb`创建connection都是假链接,尽量不要使用真实的链接避免用户因为误操作导致数据库/链接的错误,带来不必要的影响.[PR-4930][15],[PR-4895][16]

### hook/operator

* Operator的模板字段使用的是[PR][4],使用`[START translate_template_fields]`以及`[END translate_template_fields]`完成文档内容的生成,而不是无用的注释
* 不要将密码或者token信息从hook或者operator传入,直接将敏感信息储存在`conn_id`中用作保密需求[PR-4895][14]

### webserver

### scheduler

### executor

## dev

* 安装Airflow的时候,需要安装`apache-airflow[devl]`,如果zsh会报错,需要更正的命令是`pip install 'apache-airflow[devel]'`
* 在本地使用`airflow webserver -p 8080`可能会报`FileNotFoundError: [Errno 2] No such file or directory: 'gunicorn'`这是因为airflow webserver启动时会调用subprocess.Popen创建子进程,webserver使用gunicorn,需要将`gunicorn`加入到`$PATH`中: `export PATH=${PATH}:/home/admin/python3.6/bin`或者建立软链接`ln –fs /home/admin/python3.6/bin/gunicorn/bin/gunicorn /bin/gunicorn`(如果使用virtualenv,需要找到virtualenv的路径)

## 疑问(to be delete)

* hook是怎么使用的,如果初始化后存在是会继续保留的么,那对`self.var`赋值之后可以继续使用?[这里][100]

---

[1]: https://github.com/apache/airflow/pull/4552#issuecomment-455618507
[2]: https://github.com/apache/airflow/pull/4699#issuecomment-464641989
[3]: https://github.com/apache/airflow/pull/4584#discussion_r250978334
[4]: https://github.com/apache/airflow/pull/4755#discussion_r259823609
[5]: https://github.com/apache/airflow/pull/4584#discussion_r250979887
[6]: https://github.com/apache/airflow/pull/4804
[7]: https://github.com/apache/airflow/pull/4903#discussion_r264924298
[8]: https://github.com/apache/airflow/pull/4779#issuecomment-473930751
[9]: https://github.com/apache/airflow/pull/4940#discussion_r266737217
[10]: https://github.com/apache/airflow/pull/4933#issuecomment-473927612
[11]: https://github.com/apache/airflow/pull/4940#discussion_r267827256
[12]: https://github.com/apache/airflow/pull/4895#pullrequestreview-218033044
[13]: https://github.com/apache/airflow/pull/4829#issuecomment-469809875
[14]: https://github.com/apache/airflow/pull/4895#issuecomment-471385356
[15]: https://github.com/apache/airflow/pull/4933#issuecomment-473927612
[16]: https://github.com/apache/airflow/pull/4895#discussion_r268205012
[17]: https://github.com/apache/airflow/pull/4747#issuecomment-465920636
[18]: https://github.com/apache/airflow/pull/4897#issuecomment-475952571
[19]: https://github.com/apache/airflow/pull/4966#issuecomment-476243906
[20]: https://github.com/apache/airflow/pull/4895#discussion_r268599120

[100]: https://github.com/apache/airflow/pull/4903#discussion_r264949505
[101]: https://github.com/apache/airflow/pull/4895#discussion_r268203954