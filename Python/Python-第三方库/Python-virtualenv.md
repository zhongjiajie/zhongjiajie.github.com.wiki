# virtualenv

[官网][1]

## 基本操作

* `virtualenv ENV`: 基础用法,创建虚拟环境
* `source /path/to/ENV/bin/activate`: 启动虚拟镜像
* `deactivate`: 退出虚拟镜像
* `rm -r /path/to/ENV`: 移除虚拟镜像

## 选项

### python

通过`--python`指定创建虚拟环境时python的版本,如果指定了 option 就需要指定的 `dest` 目录

### system-site-packages

使用系统的python包 `virtualenv --system-site-packages ENV`

---

[1]: https://virtualenv.pypa.io/en/latest/
