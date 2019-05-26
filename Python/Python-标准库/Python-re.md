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