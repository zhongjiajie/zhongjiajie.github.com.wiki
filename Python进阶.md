# Python进阶

## itertools

### product

获取列表的笛卡尔积

```python
import itertools
for element in itertools.product(list1, list2, list3):
    print(element)
```

更原始的方式是通过列表解析获得多个列表的笛卡尔积

```python
[[i, j] for i in list1 for j in list2]
```

## tmp

* [Python3之 contextlib实现上下文管理](http://www.cnblogs.com/wang-yc/p/6640873.html)
