# Python-注意事项

## 避免使用可变默认值

python中应该避免使用可变默认值(Mutable defaults)

    ```py
    def __init__(self, a, b={}):
    # 应该避免 且应该使用
    def __init__(self, a, b):
        self.a = a
        self.b = b or {}
    ```
