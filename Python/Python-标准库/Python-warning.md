# python-warnings

numpy提示`numpy.dtype size changed`[RuntimeWarning: numpy.dtype size changed, may indicate binary incompatibility][6]

```py
import warnings
warnings.filterwarnings("ignore", message="numpy.dtype size changed")
warnings.filterwarnings("ignore", message="numpy.ufunc size changed")
```

---

[6]: https://stackoverflow.com/a/18072799/7152658