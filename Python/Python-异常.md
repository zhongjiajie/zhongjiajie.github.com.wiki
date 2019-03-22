# Python-异常

## FAQ

### 处理异常后只有raise没有异常名称

处理异常后如果只有`raise`没有别的输出, 意味着将原来的异常重新抛出来

```py
session = settings.Session()
try:
    yield session
    session.commit()
except Exception:
    session.rollback()
    raise  # 将在try模块抓获的异常抛出
finally:
    session.close()
```