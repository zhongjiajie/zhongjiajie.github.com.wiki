# Python功能实现

## tmp

* python一些值得研究的模块:
  * [python-pexpect](https://github.com/pexpect/pexpect): Pexpect is a Pure Python Expect-like module
  * [python-paramiko](https://github.com/paramiko/paramiko): Python SSH module

## 如何调用python解释器

* 直接使用python关键字进入终端设备(tty)
* `python -c command [arg] ...`: 将`-c`后面的代码交给python解释器运行
* `python -m module [arg] ...`: 将python中的部分模块按照指定的参数运行

## str

### 格式化字符串

The f in *f-strings* may as well stand for *fast*:f-strings are faster than both `%`-formatting and `str.format()`. As you already saw, f-strings are expressions evaluated at runtime rather than constant values. Here’s an excerpt from the docs

> “F-strings provide a way to embed expressions inside string literals, using a minimal syntax. It should be noted that an f-string is really an expression evaluated at run time, not a constant value. In Python source code, an f-string is a literal string, prefixed with f, which contains expressions inside braces. The expressions are replaced with their values.” ([Source](https://www.python.org/dev/peps/pep-0498/#abstract))

* "Old Style" String Formatting (`%` Operator):
  * `'Hello, %s' % name`: format string value
  * `'%x' % errno`:  use the `%x` format specifier to convert an *int* value to a *string*
  * `'Hey %(name)s, there is a 0x%(errno)x error!' % {"name": name, "errno": errno }`: `%` format with dict
* "New Style" String Formatting (`str.format`)(坏处是如果有大量的元素要赋值要写多个赋值符号,此时可以生成一个*dict*然后unpackage这个dict, 或者升级python用*f-string*)
  * `"Hello, {}. You are {}.".format(name, age)`: replace fields are marked by curly braces
  * `"Hello, {1}. You are {0}.".format(age, name)`: reference variables by their index
  * with param assignment

    ```python
    person = {'name': 'Eric', 'age': 74}
    "Hello, {name}. You are {age}.".format(name=person['name'], age=person['age'])
    ```

  * unpackage with dict

    ```python
    person = {'name': 'Eric', 'age': 74}
    "Hello, {name}. You are {age}.".format(**person)
    ```

* *f-Strings*: A New and Improved Way to Format Strings in Python 3.6
  * similar to the `str.format()` but less verbose

    ```python
    name = "Eric"
    age = 74
    f"Hello, {name}. You are {age}."
    ```

  * Arbitrary Expressions: Because f-strings are *evaluated at runtime*, you can put any and all valid Python expressions in them. This allows you to do some nifty things
    * `f"{2 * 37}"`: return '74'
    * `name = "Eric Idle"; f"{name.lower()} is funny."`: lower the str, return 'eric idle is funny.'
    * user defind function
      ```python
      def to_lowercase(input):
          return input.lower()
      name = "Eric Idle"
      f"{to_lowercase(name)} is funny."
      # 'eric idle is funny.'
      ```

*format*可以扩展很多格式

* `^ < >`: 分别表示居中 左对齐 右对齐 后面带宽度
* `:` 号后面带填充的字符 只能是一个字符 不指定则默认是用空格填充
* `+`: 表示在正数前显示*+* 负数前显示 *-*  （空格）表示在正数前加空格
* `b d o x`: 分别是二进制(Binary system) 十进制(Decimal system) 八进制(Octal number system) 十六进制(Hexadecimal)
* `{}`: 使用大括号 {} 来转义大括号

相关例子如下:
*f* stand for *float*, *d* stand for *decimal*

* `{:.2f}`: 保留小数点后两位 `"{:.2f}".format(3.1415926); "3.14"`
* `{:+.2f}`: 带符号保留小数点后两位 `"{:.2f}".format(3.1415926); "+3.14"`
* `{:.0f}`: 不带小数
* `{:0>2d}`: 数字补零 (填充左边, 宽度为2) `"{:0>2d}".format(5); "05"`
* `{:x<4d}`: 数字补x (填充右边, 宽度为4) `"{:x<4d}".format(5); 5xxx`
* `{:,}`: 以逗号分隔的数字格式 `"{:,}".format(1000000); 1,000,000`
* `{:.2%}`: 两位小数百分比格式 `"{:.2%}".format(0.256); 25.60%`
* `{:10d}`: 右对齐(默认) 宽度为10 `"{:10d}".format(13); "        13"`
* `{:<10d}`: 左对齐宽度为10 `"{:<10d}".format(13); "13        "`
* `{:^10d}`: 中间对齐 宽度为10 `"{:^10d}".format(13); "    13   "`

## 数字 number

### 进制转换

* 获取3进制的int20: `int('20', base=3)`结果是6, 相当于`20 / 10 * 3 = 6`

## 序列

### 排序

* [sorting how to](https://docs.python.org/3/howto/sorting.html)

### 序列的比较

两个相同类型的序列才可以比较,比较的时候是将先比较两个序列的第一个元素,如果相等则比较两个序列的下一个元素.下面的全是true

* `(1, 2, 3) < (1, 2, 4)`及`[1, 2, 3] < [1, 2, 4]`
* `(1, 2, 3, 4) < (1, 2, 4)`
* `(1, 2) < (1, 2, -1)`
* `(1, 2, 3) == (1.0, 2.0, 3.0)`

### sorted

对序列进行排序,可指定排序的key及是否倒序

```shell
sorted(iterable, /, *, key=None, reverse=False)
   Return a new list containing all items from the iterable in ascending order.
   A custom key function can be supplied to customize the sort order, and the
   reverse flag can be set to request the result in descending order.
```

其中还可以根据自定义的函数进行排序,写一个自定义函数,然后`sorted(iter, key=UDF)`的方式实现排序

### reversed

调转序列顺序

```shell
class reversed(object)
  reversed(sequence) -> reverse iterator over values of the sequence
  Return a reverse iterator
```

### 循环

* 循环字典: `for k, v in d.items()`
* 循环序列: `for i in sequence`,sequence包括list及set
* 带序号的循环序列: `for i, v in enumerate(sequence)`,sequence包括list和set
* 同时循环两个或以上的序列(相同索引号循环): `for s1, s2 in zip(sequence1, sequence2)`

## List

### list创建

* list方法创建: `list("JQKA")`通过list方法创建出`["J","Q","K","A"]`列表
* 列表解析创建: `[str(n) for n in range(2, 11)]`创建`["2","3","4","5","6","7","8","9","10"]`
* 创建嵌套的list: 正确的创建方式应该是`l = [['_'] * 3 for i in range(3)]`,此时的标记才是正确的,如`l[1][2]='X';`l的值是`[['_', '_', '_'], ['_', '_', 'X'], ['_', '_', '_']]`.如果使用`l = [['_'] * 3] * 3`初始值可以得到与前一种方式类似的结果,但是其实际情况是创建了指向`['_', '_', '_']`的三个引用,更新值的时候会有所不同`l[1][2]='X'`,此时的l值是`[['_', '_', 'X'], ['_', '_', 'X'], ['_', '_', 'X']]`

  ```python
  # 方法一类似, 每次生成一个新对象 append 到 l 中
  l = []
  for i in range(3):
      row=['_'] * 3
      l.append(row)

  # 方法二类似, 追加同一个对象 row 到 l中去
  row = ['_'] * 3
  l = []
  for i in range(3):
      l.append(row)
  ```

### list元素拼接

* 列表通过符号拼接成字符串

```python
# 1
a = ["1", "2", "3", "test", "tmp"]
"/".join(a)
a = [1, 2, 3, "test", "tmp"]  # 如果有元素非str类型
"/".join(map(str, a)) # 或者用 列表解析 "/".join(str(i) for i in a)
)
# 2
from str import join  #  更加容易理解的版本
sentence = ['this','is','a','sentence']
join(sentence, "-")
# 3
import os
os.path.join(*map(str, a)  # 只能时路径分隔符,但是会自动合并多余的 "/" 符号
```

* 两个列表拼接
  * 直接用`+`号: `[str(n) for n in range(2, 11)] + list('JQKA')`

### 实现两个列表相减

```python
# list1 - list2
[i for i in list1 if i not in list2]
# 或者新建一个类对减法进行重载
class MyList(list):
    def __init__(self, *args):
        super(MyList, self).__init__(args)

    def __sub__(self, other):
        return self.__class__(*[item for item in self if item not in other])
x = MyList(1, 2, 3, 4)
y = MyList(2, 5, 2)
z = x - y
```

### 基本的方法

[Data Structures][8]

* 其中`append extend insert remove clear sort reverse`只是修改了列表的值但是没有返回值(他们的返回值默认为None)
* `append`: `list.append(x)`Add an item to the end of the list. Equivalent to `a[len(a):] = [x]`
* `extend`: `list.extend(iterable)`Extend the list by appending all the items from the iterable. Equivalent to `a[len(a):] = iterable`
* `insert`: `list.insert(i, x)`Insert an item at a given position. The first argument is the index of the element before which to insert, so a.`insert(0, x)` inserts at the front of the list, and `a.insert(len(a), x)` is equivalent to `a.append(x)`
* `remove`: `list.remove(x)`Remove **the first item** from the list whose value is equal to x. It raises a **ValueError** if there is no such item
* `pop`: `list.pop([i])`Remove the item at the given **position** in the list, and return it. If no index is specified, a.pop() removes and returns **the last item** in the list. (The square brackets around the i in the method signature denote that the parameter is **optional**, not that you should type square brackets at that position. You will see this notation frequently in the Python Library Reference.)
* `clear`: `list.clear()`Remove all items from the list. Equivalent to del `a[:]`
* `index`: `list.index(x[, start[, end]])`Return **zero-based** index in the list of the first item whose value is equal to x. Raises a **ValueError** if there is no such item
  * The optional arguments start and end are interpreted as in the slice notation and are used to limit the search to a particular subsequence of the list. **The returned index is computed relative to the beginning of the full sequence rather than the start argument**
* `count`: `list.count(x)`Return the number of times x appears in the list
* `sort`: `list.sort(key=None, reverse=False)`Sort the items of the list in place (the arguments can be used for **sort customization**, see [sorted()](https://docs.python.org/3/library/functions.html#sorted) for their explanation)
* `reverse`: `list.reverse()`Reverse the elements of the list in place
* `copy`: `list.copy()`Return a **shallow copy** of the list. Equivalent to `a[:]`
* `count`: `list.count(item)`item的数量

### 把list当作stack

主要的方法是:

* `append`: 入栈
* `pop`: 出栈
* `len(list)`: 查看栈中元素数量

### 把list当作queue

list本身可以通过`append`以及`pop(index)`完成一些列的操作,但是在`pop`或者在头部`insert(0, e)`的时候由于要移动移动整个列表的全部元素,所以会很慢,如果想要实现队列的功能,最好使用`collections.deque`,他专门用于在列表的两边进行快速插入和弹出

```python
from collections import deque
queue = deque(["Eric", "John", "Michael"])
queue.append("Terry")
queue  # ["Eric", "John", "Michael", "Terry"]
queue.popleft()  # Eric
queue  # ["John", "Michael", "Terry"]
```

### List Comprehensions

要了解列表解析的逻辑过程,这样才能写出正确的代码,其解析的原则是:如果只有一个中括号会按照for和if的顺序解析,最后计算列表元素的值(看下面递进解析列表解析数据);如果有多个中括号会先从外到内解析括号的表达式(看下面的嵌套列表)，**列表推导也可能被滥用,通常的原则是,只用列表推导来创建新的列表,并且尽量保持简短。**

* 简单的列表解析: `[x**2 for x in range(10)]`得到的是`0-9`的平方列表,相当于`for x in range(10): x**2`
* 复杂点的列表解析: `[(x, y) for x in [1,2,3] for y in [3,1,4] if x != y]`拥有多个`for`或者`if`的列表解析,相当于

   ```python
   combs = []
   for x in [1,2,3]:
       for y in [3,1,4]:
           if x != y:
               combs.append((x, y))
   ```

* 递进处理列表解析数据: `vec = [[1,2,3], [4,5,6], [7,8,9]];[num for elem in vec for num in elem];`得到的是`[1, 2, 3, 4, 5, 6, 7, 8, 9]`
* 嵌套列表

    ```python
    matrix = [[1, 2, 3, 4],[5, 6, 7, 8],[9, 10, 11, 12]]
    [[row[i] for row in matrix] for i in range(4)]
    # [[1, 5, 9], [2, 6, 10], [3, 7, 11], [4, 8, 12]]
    # 相当于下面,会先解析外层括号 再解析里层嵌套
    transposed = []
    for i in range(4):
        transposed.append([row[i] for row in matrix])
    # 当前用内置的函数处理可能更加快一点
    list(zip(*matrix))
    # [[1, 5, 9], [2, 6, 10], [3, 7, 11], [4, 8, 12]]
    ```

* 通过列表解析获取笛卡尔积`[[i, j] for i in list1 for j in list2]]`

### 生成器表达式

在大数据量的情况下比列表解析要更高效,内存占用率更低,因为他遵循了

### del操作

可以删除列表中的元素或者切片,与pop相比没有返回被删除的元素,也可以对切片进行删除

* 删除单个元素: `l = list(range(5)); l; del l[0]; l`
* 删除列表的切片: `l = list(range(5)); l; del l[0:2]; l`

## dict

序列是通过数据序号获得元素,dict是通过key获得元素.其中key可以是任何类型的不可变对象(string, number永远可以作为key,tuple如果只含有strings numbers tuples作为元素也可以作为key,但是如果含有可变对象就不能作为key),list作为可变对象不能作为key,因为他可以通过索引切片改变元素的值

应该把dict看作一个键值对,并且是key唯一的键值对.

* 最基本操作是使用键值储存和读取元素
* 可以通过`del d['key']`删除指定的key:value对
* 如果对已经存在的key赋值会用新值替换旧值
* 通过`'key' in dict`判断key在不在字典里面(或者`not in`))
* 通过`list(dict)`查看字典的所有key
* 通过`sorted(dict)`查看字典的所有key,且通过指定的规则排序

### dict创建

* 通过大括号: `d = {'one': 1, 'two': 2}`
* 通过`dict`+赋值表达式方法创建: `dict(one=1, two=2)`,注意此时string不用加引号(值适合key全部是string的时候)
* 通过`dict`+有键值对的序列创建: `dict([('one', 1), ('two', 2)])`,此时的string要加上引号
* `d = dict.fromkeys('k1', 'k2', 'k3')`: 根据key创建只有

### 转化成kv对

```python
d = {
    "key1": "val1",
    "key2": "val2"
}
pair = ["{0}={1}".format(k, v) for k, v in d.items()]
"/".join(pair)
```

### 过滤已有字典部分值

```python
# 用字典解析
# py2
res = dict((k,v) for k,v in kwargs.iteritems() if v is not None)
# py3
res = {k:v for k,v in kwargs.items() if v is not None}
```

* 检测 Pyhton 版本，py2还是py3

```python
import sys

if sys.version_info[0] < 3:
    print('python version is 2')
else:
    print('python version is 3)

PY3 = sys.version_info[0] == 3
if PY3:
  <py3 part>
else:
  <py2 part>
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

## tuple

tuple和list看起来非常类似,但是他们有明显不同的使用情况和目的

* tuple是不可变对象,通常用来存放异构数据,然后通过unpack或者index来访问里面的内容,或者通过`collections.nametuple`的属性来访问
* list是可变对象,通常存放同类型的数据,然后通过遍历的方式访问元素

```python
# 一般tuple的定义和赋值
t = 12345, 54321, 'hello!' # (12345, 54321, 'hello!')
t[0]  # 12345
u = t, (1, 2, 3, 4, 5)     # ((12345, 54321, 'hello!'), (1, 2, 3, 4, 5))
# tuple 是不可变对象
t[0] = 8888     # 报错tuple object does not support item assignment
v = ([1, 2, 3], [3, 2, 1])  # 但是不可变对象的tuple可以包含可变对象,比如list

# 声明空 tuple 或者 只有一个元素的 tuple
empty = ()  # 直接用括号括起来
singleton = 'hello',  # 声明一个元素的tuple,注意最后的逗号, 或者可以 singleton = ('hello',)
```

* 序列解包,将右侧序列的值解包到左侧多个变量,需要左侧的变量和右侧的一样多: `t = (1, 'zhongjiajie', 23); id, name, age = t`

## set

set是一个无序集合,没有重复元素,能实现快速检测元素是否存在及元素去重.创建集合使用`set`或者`{}`,其中如果要创建空集合只能使用`set()`,因为`{}`会默认创建一个新字典

```python
basket = {'apple', 'orange', 'apple', 'pear', 'orange', 'banana'} # {'orange', 'banana', 'pear', 'apple'}
# fast membership testing
'orange' in basket  # True

# 通过分隔字符串创建
a = set('abracadabra')  # a = {'a','b','r','a','c','a','d','a','b','r','a'}
```

一些数学运算:

* in a but not in b: `a - b`
* in a or b or both: `a | b`
* in both a and b: `a & b`
* in a or b but not both: `a ^ b`

和列表解析一样,支持集合解析: `a = {x for x in 'abracadabra' if x not in 'abc'}`

## assert

断言方法,它有助于在程序的早期发现问题,而不是等到程序后期才发现条件不符合`assert is a statement and not a function even in python3`,所以不能使用`assert(condition)`,使用的标准是`assert <condition>, "assertion failed output"`

```python
# telling the program to test that condition, and immediately trigger an error if the condition is false
assert condition
# equivalent
if not condition:
    raise AssertionError()
```

## 部分函数

### ord

与`chr`是想相对应操作,ord获取的是一个字符串或者unicode所代表的整数,如`ord('a')=97`及`ord('€')=8364`

### isinstance

* `isinstance(obj, list)`: 判断obj是不是`list`实例
* `isinstance(obj, (list,tuple))`: 判断obj是不是`list`实例或者`tuple`实例

## 条件运算符

* `in`与`not in`判断元素是否在序列里面
* `is`与`is not`判断是否同一个对象
* 较为复杂的判断`a < b == c`,等同于`(a < b) and (b == c)`
* `and or not`连接判断条件,整体优先级小于比较运算符.优先级`not > and > or`,所以`A and not B or C`等同于`(A and (not B)) or C`
  * `and or`又称为短路运算符,and中只要有一个是false后面的就不会执行,or中只要有一个是true后面的就不执行

## math

* `math.pow(x, y)`: x的y次方,等价与`x**y`

## bisect

管理已排序的序列

* `bisect.bisect(seq, needle)`: 查看needle中对应有序序列list的index,然后通过`seq.insert(index, needle)`完成插入
* `bisect.insort(seq, needle)`: 将needle直接插入有序序列list中,完成了`bisect.bisect(seq, needle); seq.insert(index, needle)`中的操作

bisect 可以用来建立一个用数字作为索引的查询表格,比如说把分数和成绩

```python
def grade(score, breakpoints=[60, 70, 80, 90], grades='FDCBA'):
    i = bisect.bisect(breakpoints, score)
    return grades[i]
```

## open simple http server, get method only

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

## 文件及文件夹

### 生成临时文件夹

```python
import errno
import shutil
from tempfile import mkdtemp
from contextlib import contextmanager

@contextmanager
def TemporaryDirectory(suffix='', prefix=None, dir=None):
    name = mkdtemp(suffix=suffix, prefix=prefix, dir=dir)
    try:
        yield name
    finally:
        try:
            shutil.rmtree(name)
        except OSError as e:
            # ENOENT - no such file or directory
            if e.errno != errno.ENOENT:
                raise e
```

### Python使用临时文件存储内容

```python
from tempfile import NamedTemporaryFile

tmpfile = NamedTemporaryFile()

# append
with open(tmpfile.name, 'a') as f:
    f.write("test content")
# write
with open(tmpfile.name, 'w') as f:
    f.write("context")
# read
with opne(tmpfile.name) as f:
    for line in f:
        # do something to f
```

### 获取文件行数

```python
# 单行代码完成统计,内存较为友好
num_lines = sum(1 for line in open(file_path) if line.rstrip())
# 如果要做得更好,比如open完了之后close文件,如果文件不能打开报错等
try:
    with open(file_path, 'r') as r:
        num = sum(1 for _ in r)
execpt IOError:
    raise IOError()

# 通过命令行调用shell完成,这个会比纯python快,但是牺牲了内存
import subprocess

def count_file_lines(file_path):
    sp_output = subprocess.check_output(['wc', '-l', file_path])
    return sp_output.split(' ')[0]
```

## 敏感信息

### 命令行获取用户密码

```python
import getpass
pswd = getpass.getpass('Password:')
```

* [Make python enter password when running a csh script][10]: 在需要输入密码的时候输入

## 库

### warnings

numpy提示`numpy.dtype size changed`[RuntimeWarning: numpy.dtype size changed, may indicate binary incompatibility][6]

```python
import warnings
warnings.filterwarnings("ignore", message="numpy.dtype size changed")
warnings.filterwarnings("ignore", message="numpy.ufunc size changed")
```

## 交互式控制台

Python相比静态语言最大的特点是有一个交互式控制台(REPL)(read-eval-print loop,读取、求值、输出的循环)

## 从源码编译二进制文件

部分情况下需要从源码编译二进制文件,编译安装的时候可能回提示ssl错误,或者说安装成功但是在REPL中`import ssl`时特使ssl未找到,都是因为安装环境没有满足要求导致的.需要进行如下操作

```shell
# 安装必需的包
apt-get install openssl libssl-dev

# 在python编译文件下 Moudles/Setup 文件中 取消部分注释
vim Modules/Setup
#修改结果如下：
# Socket module helper for socket(2)
_socket socketmodule.c timemodule.c

# Socket module helper for SSL support; you must comment out the other
# socket line above, and possibly edit the SSL variable:
#SSL=/usr/local/ssl
_ssl _ssl.c \
-DUSE_SSL -I$(SSL)/include -I$(SSL)/include/openssl \
-L$(SSL)/lib -lssl -lcrypto

# 重新编译安装
./configure
make && make install
```

## Ref

* [Calling an external command in Python][1]
* [Get parent of current directory from Python script][2]
* [How do I calculate the date six months from the current date using the datetime Python module][3]
* [What's the simplest way to subtract a month from a date in Python][4]
* [Python set datetime hour to be a specific time][5]
* [List comprehension on a nested list][6]
* [RuntimeWarning: numpy.dtype size changed, may indicate binary incompatibility][6]
* [Data Structures][8]
* [Make python enter password when running a csh script][10]

* [1]: https://stackoverflow.com/questions/89228/calling-an-external-command-in-python
* [2]: https://stackoverflow.com/a/30218825/7152658
* [3]: https://stackoverflow.com/a/546356/7152658
* [4]: https://stackoverflow.com/a/14459459/7152658
* [5]: https://stackoverflow.com/a/23642695/7152658
* [6]: https://stackoverflow.com/a/18072799/7152658
* [7]: https://stackoverflow.com/a/40846742
* [8]: https://docs.python.org/3/tutorial/datastructures.html
* [9]: https://stackoverflow.com/a/5142453/7152658
* [10]: https://stackoverflow.com/a/230986/7152658