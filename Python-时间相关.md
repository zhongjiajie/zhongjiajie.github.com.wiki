# python-时间相关

## 获取指定时区的时间

```python
from datetime import datetime
from pytz import timezone

# 获取指定时区的当前时间
tz_self = timezone('Asia/Shanghai')
datetime.now(tz=tz_self)

# 获取指定时区的指定时间
datetime(2018, 1, 1, tzinfo=tz_self)

# 获UTC当前时间
datetime.utcnow()
```