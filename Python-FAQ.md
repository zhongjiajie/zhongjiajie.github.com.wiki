# Python-FAQ

## package

### 安装升级

* 通过`wheel`包安装报错,不支持该平台.可以通过`python -c "import pip; print(pip.pep425tags.get_supported())"`打印看看支持的wheel包类型,修改下载好的wheel包名称[Cannot install package from wheel format][3][pip安装报错：is not a supported wheel on this platform][4]
* [Upgrading all packages with pip][2]
* 用`pip`升级全部的软件包 [Upgrading all packages with pip][2] `pip freeze --local | grep -v '^\-e' | cut -d = -f 1  | xargs -n1 pip install -U`，或者只挑选过期的升级 `pip list --outdated --format=freeze | cut -d = -f 1 | xargs -n1 pip install -U`

### import package

* [Python ImportError: cannot import name itemgetter](https://stackoverflow.com/questions/21657685/python-importerror-cannot-import-name-itemgetter): 和python内置模块名冲突，You should rename your file to not conflict with Python's standard library.

## function and property

* 内置方法，查看某个模块的属性和方法`dir(sys)`，查看方法的详情`help(sys)`

## 查看函数耗时

### timeit

```python
import timeit
def timeit_add(a, b):
    return a + b
a = 1
b = 3
timeit.timeit('"-".join([str(n) for n in range(100)])', number = 10000)
timeit.timeit('def timeit_add(a, b): return a + b; timeit_add(1 ,3)', number = 10000)
```

## 查看变量或者属性是否存在

[SO-How do I check if a variable exists][5]

```python
# To check the existence of a local variable
if 'myVar' in locals():
    # myVar exists.
# To check the existence of a global variable
if 'myVar' in globals():
    # myVar exists.
# To check if an object has an attribute:
if hasattr(obj, 'attr_name'):
    # obj.attr_name exists.
```

## 判断两个list是否相等

[判断两个list是否相等][6]

```py
# a & b should be considered equal, because they have exactly the same elements, only in different order.
a = [1, 2, 3, 1, 2, 3]
b = [3, 2, 1, 3, 2, 1]

# O(n): The `Counter()` method is best (if your objects are hashable)
def compare(s, t):
    return Counter(s) == Counter(t)
# O(n log n): The `sorted()` method is next best (if your objects are orderable):
def compare(s, t):
    return sorted(s) == sorted(t)
# O(n * n): If the objects are neither hashable, nor orderable, you can use equality
def compare(s, t):
    t = list(t)   # make a mutable copy
    try:
        for elem in s:
            t.remove(elem)
    except ValueError:
        return False
    return not t
```

## ref

* [Upgrading all packages with pip][2]
* [Cannot install package from wheel format][3]
* [SO-How do I check if a variable exists][5]

[2]: https://stackoverflow.com/a/3452888/7152658
[3]: https://stackoverflow.com/a/28111899/7152658
[4]: https://www.cnblogs.com/nice-forever/p/5371906.html
[5]: https://stackoverflow.com/a/843293/7152658
[6]: https://stackoverflow.com/a/7829388
