# Python-re

## 切割

切割字符串

```py
test = 'abc|def;gh'
# 普通切割
test.split('|')
# 正则切割
import re
re.split('\||;', test)
```

## compile

正则的时候非常有用,它将正则表达式编译成一个对象,可以加快速度并重复使用

```py
regex='<div class=".*">(.*)</div>'
pattern = re.compile(regex)
re.findall(pattern,text)
```
