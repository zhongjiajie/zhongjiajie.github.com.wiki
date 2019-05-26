# Python-pip

* pin库majoy版本,指定安装[版本][1]: `mock-django~=0.6.10`: It means it will select the latest version of the package, greater or equal to 0.6.10, but still in the 0.6.* version, so it won't download 0.7.0 for example.

## FAQ

### 升级pip自己

`pip install --upgrade pip`

### wheel包安装报错

* 先升级`pip``wheel``setuptools`然后在尝试一次
* 通过`wheel`包安装报错,不支持该平台.可以通过`python -c "import pip; print(pip.pep425tags.get_supported())"`打印看看支持的wheel包类型,修改下载好的wheel包名称[Cannot install package from wheel format][3][pip安装报错：is not a supported wheel on this platform][4]

### 升级全部包

用`pip`升级全部的软件包 [Upgrading all packages with pip][2] `pip freeze --local | grep -v '^\-e' | cut -d = -f 1  | xargs -n1 pip install -U`，或者只挑选过期的升级 `pip list --outdated --format=freeze | cut -d = -f 1 | xargs -n1 pip install -U`

[1]: https://stackoverflow.com/a/39590286/7152658
[2]: https://stackoverflow.com/a/3452888/7152658
[3]: https://stackoverflow.com/a/28111899/7152658
[4]: https://www.cnblogs.com/nice-forever/p/5371906.html