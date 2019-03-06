# Airflow-contrib

## code

* 对于Fix任何代码,尽量都要增加单元测试,为了让别人重构时能够更好的测试,连[log都可以增加测试][2]
* 写代码时候要和项目尽量统一,但是不能一味和别人一样,要知道这样写的原因,看看有没有改进的空间,不然会出现[类似这样][3]的低级代码
* 增加功能或者修复bug的时候要看看是否缺少单元测试和文档,如果缺少则需要补充相应的
* Operator的模板字段使用的是[Sphinx-generated documentation][4],使用`[START translate_template_fields]`以及`[END translate_template_fields]`完成文档内容的生成,而不是无用的注释
* 如果引用了extra package,在单元测试的时候可以使用`try/except ImportError`以及作用在class上的`@unittest.skipIf`跳过单元测试
* 如果文档引用了大段代码,应该将代码放到example,然后在文档中用链接的方式引用代码

## pipline

* 别人review了代码之后,如果有suggest可以将suggest接受,Airflow允许`git push -f`

## project

* 设置邮箱收件形式,以对话形式显示邮件列表
* [minor changes no need for JIRA ticket][1]: just doc change or python docstring change

---

[1]: https://github.com/apache/airflow/pull/4552#issuecomment-455618507
[2]: https://github.com/apache/airflow/pull/4699#issuecomment-464641989
[3]: https://github.com/apache/airflow/pull/4584#discussion_r250978334
[4]: https://github.com/apache/airflow/pull/4755#discussion_r259823609
[5]: https://github.com/apache/airflow/pull/4584#discussion_r250979887