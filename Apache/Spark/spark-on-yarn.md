# spark on yarn

* [yarn-client vs yarn-cluster][1]

## 调优

### 143内存错误

* 增加`spark.yarn.executor.memoryOverhead`的值,设置executor的最大内存数,当内存使用量超过这个量时,yarn就会主动kill掉这个container

---

[1]: https://stackoverflow.com/a/21000653