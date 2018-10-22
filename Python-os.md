# Python-os

## os.getcwd

获得当前工作路径,相当于shell的`pwd`

## os.chdir

切换当前工作路径,如果有时候你只需要临时切换路径然后回来的,可以使用上下文管理器切换去目标路径然后回来

```python
from contextlib import contextmanager
import os

@contextmanager
def cd(newdir):
    prevdir = os.getcwd()
    os.chdir(os.path.expanduser(newdir))
    try:
        yield
    finally:
        os.chdir(prevdir)

# 然后就可以这样进行调用了
os.chdir('/home')
with cd('/tmp'):
    # something you do in '/tmp' dir
# Directory is now back to '/home'.
```

## os.unlink

删除文件,如果文件是一个目录则返回一个错误

## os.listdir

获取指定路径的文件/文件夹列表,相当于shell的`ls`,比较常与`os.getcwd()`混用获取当前路径的文件或文件夹`os.listdir(os.getcwd())`