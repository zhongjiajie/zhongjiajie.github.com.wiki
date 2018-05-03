# Python零碎

* 内置方法，查看某个模块的属性和方法`dir(sys)`，查看方法的详情`help(sys)`
* [Make python enter password when running a csh script][1]: 在需要输入密码的时候输入
* python `int` 转换相关，`int('20', base=3)` 结果是6，当`base`不为空的时候，相关于对于整数进制的转换，相当于`20 / 10 * 3 = 6`
* 用`pip`升级全部的软件包 [Upgrading all packages with pip][2] `pip freeze --local | grep -v '^\-e' | cut -d = -f 1  | xargs -n1 pip install -U`，或者只挑选过期的升级 `pip list --outdated --format=freeze | cut -d = -f 1 | xargs -n1 pip install -U`

## FAQ

* [Python ImportError: cannot import name itemgetter](https://stackoverflow.com/questions/21657685/python-importerror-cannot-import-name-itemgetter): 和python内置模块名冲突，You should rename your file to not conflict with Python's standard library.
* [Make python enter password when running a csh script][1]
* [Upgrading all packages with pip][2]
* 通过`wheel`包安装报错,不支持该平台.可以通过`python -c "import pip; print(pip.pep425tags.get_supported())"`打印看看支持的wheel包类型,修改下载好的wheel包名称[Cannot install package from wheel format][3][pip安装报错：is not a supported wheel on this platform][4]

[1]: https://stackoverflow.com/a/230986/7152658
[2]: https://stackoverflow.com/a/3452888/7152658
[3]: https://stackoverflow.com/a/28111899/7152658
[4]: https://www.cnblogs.com/nice-forever/p/5371906.html
