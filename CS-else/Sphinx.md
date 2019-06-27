# Sphinx

## FAQ

### 代码中自动文档生成需要有一行空行

[这里][2]

### Duplicate explicit target name errors

同一个页面如果有同名的网址引用会导致报错,这时可以使用`anonymous reference`,链接的结尾使用`__`替换`_`

```rst
-  `Details <https://github.com/signalfx/integrations/tree/release/collectd>`_
-  `Details <https://github.com/signalfx/integrations/tree/release/collectd-docker>`_
-  `Details <https://github.com/signalfx/integrations/tree/release/signalfx-metadata>`_
```

```rst
-  `Details <https://github.com/signalfx/integrations/tree/release/collectd>`__
-  `Details <https://github.com/signalfx/integrations/tree/release/collectd-docker>`__
-  `Details <https://github.com/signalfx/integrations/tree/release/signalfx-metadata>`__
```

详情查看[这里][1]

---

[1]: https://github.com/sphinx-doc/sphinx/issues/3921
[2]: https://stackoverflow.com/a/45880349/7152658
