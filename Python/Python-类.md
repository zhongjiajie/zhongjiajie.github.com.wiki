# Python-类

## super

通过`super`可以调用父类的方法,避免了重复代码,方便维护.[super的简单使用][3]

```py
class MySuper(object):
    def __init__(self,a):
        self.a = a

class MySub(MySuper):
    def __init__(self,a,b):
        self.b = b
        super().__init__(a)

my_sub = MySub(42,'chickenman')
print(my_sub.a)    # 42
print(my_sub.b)    # chickenman
# a变量的赋值没有放在子类中,而是放在父类中完成
```

[py2和py3中的区别][1]: python3中`super() -> same as super(__class__, self)`, python2中则要使用`super(CurrentClass, self)`

所以python3中可以这样使用[here][2]

```py
class C(B):
    def method(self, arg):
        super().method(arg)    # This does the same thing as:
                               # super(C, self).method(arg)
```

## FAQ

### init时如果为None设为默认值

类处理中`__init__`部分默认值为None，如果没有话的化为列表或者别的默认值

```py
class tmp:
    def __init__(self, a, b=None):
        self.a = a
        self.b = b or [] # b or []或选取第一个不为None的值
```

---

[1]: https://stackoverflow.com/a/10483204
[2]: https://docs.python.org/3/library/functions.html#super
[3]: https://stackoverflow.com/a/48977898/7152658