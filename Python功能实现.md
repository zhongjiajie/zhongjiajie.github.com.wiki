# Python功能实现

* 检测 Pyhton 版本，py2还是py3

```python
import sys

if sys.version_info[0] < 3:
    print('python version is 2')
else:
    print('python version is 3)
```

* 列表
* 循环列表带上序号

```shell
# 指定序号从1开始，不然默认从零开始
for i, v in enumerate(list, 1):
    print(i, v)
```

* 嵌套列表解析

```python
l = [['40', '20', '10', '30'], ['20', '20', '20', '20', '20', '30', '20']]
[[float(y) for y in x] for x in l]
```

* open simple http server, get method only

```shell
# python 2
python2 -m SimpleHTTPSerer
# python 3
python3 -m http.server
```

* python运行shell或者cmd命令

  * 通过`os.system`模块

    ```python
    import os

    bash_commnad = 'ls -al'
    os.system(bash_command)
    ```

  * 推荐用法：通过`subprocess`模块，参考[Calling an external command in Python][1]

    ```python
    import subprocess

    p = subprocess.Popen('ls', shell=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    # 处理命令的输出
    for line in p.stdout.readlines():
        print line,
    retval = p.wait()
    ```

* python日期处理

```python
from datetime import datetime, timedelta

# 今天日期
now = datetime.now().strftime('%Y%m%d')
print(now)

# 两天后日期
delta = timedelta(days=2)
two_day_after = datetime.now() + delta

# 六个月前日期
delta = timedelta(6 * 365 / 12)
six_month_ago = datetime.now() + delta

# 粗暴获取当前时间month - 1 时间 [这里][4]
import datetime
import dateutil.relativedelta

d = datetime.datetime.strptime("2013-03-31", "%Y-%m-%d")
d2 = d - dateutil.relativedelta.relativedelta(months=1)
print d2

# 将时间中的某个部分其换成指定的时间 [这里][5]
from datetime import datetime
now = datetime.now()
sepcial_time = now.replace(hour=12, minute=00)

# 将 unixtime 转成可读
https://stackoverflow.com/a/3682808/7152658
import datetime
print(datetime.datetime.fromtimestamp(int("1284101485")).strftime('%Y-%m-%d %H:%M:%S'))
```

* 获取父目录名 [这里][2]

```python
# python2
# 目录结构的父目录
import os
print os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
# 运行环境的父目录
print(os.path.dirname(os.getcwd()))

# python3
# 上面的方法适用 外加
print(pathlib.Path().absolute().parent)
print(pathlib.Path(__file__).parent.parent)
```

* 类处理中`__init__`部分默认值为None，如果没有话的化为列表

```python
class tmp(object):
    def __init__(self, a, b=None):
        self.a = a
        self.b = b or [] # b or []或选取第一个不为None的值
```

* 切割字符串

```python
test = 'abc|def;gh'
# 普通切割
test.split('|')
# 正则切割
import re
re.split('\||;', test)
```

* Python使用临时文件存储内容

```python
from tempfile import NamedTemporaryFile

tmpfile = NamedTemporaryFile()

with open(tmpfile.name, 'a') as f:
    f.write("test content")
```

## Ref

* [Calling an external command in Python][1]
* [Get parent of current directory from Python script][2]
* [How do I calculate the date six months from the current date using the datetime Python module][3]
* [What's the simplest way to subtract a month from a date in Python][4]
* [Python set datetime hour to be a specific time][5]
* [List comprehension on a nested list][6]


* [1]: https://stackoverflow.com/questions/89228/calling-an-external-command-in-python
* [2]: https://stackoverflow.com/a/30218825/7152658
* [3]: https://stackoverflow.com/a/546356/7152658
* [4]: https://stackoverflow.com/a/14459459/7152658
* [5]: https://stackoverflow.com/a/23642695/7152658
* [6]: https://stackoverflow.com/a/18072799/7152658