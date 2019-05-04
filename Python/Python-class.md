# Python-class

## super

[py2和py3中的区别][1]: python3中`super() -> same as super(__class__, self)`, python2中则要使用`super(CurrentClass, self)`

所以python3中可以这样使用[here][2]

```py
class C(B):
    def method(self, arg):
        super().method(arg)    # This does the same thing as:
                               # super(C, self).method(arg)
```

---

[1]: https://stackoverflow.com/a/10483204
[2]: https://docs.python.org/3/library/functions.html#super