# spark-FAQ

## minMemoryAllocation error

* 错误提醒: New Memory allocation 1044273 bytes is smaller than the minimum allocation size of 1048576 bytes.
* 解决方式: `hiveContext.setConf("parquet.memory.min.chunk.size", (1024 * 32).toString)`
* [Parquet异常问题排查][1]

## Container exited with a non-zero exit code 143

[Spark – Container exited with a non-zero exit code 143][1]

这种情况一般是资源不足造成的,spark的资源不足一般可以调整**cores**, **memory** **memoryOverhead**

### memoryOverhead

设置driver或者executor内存的最大值,当两者的内存到达设定的memoryOverhead之后就会被yarn kill掉

```sh
spark.yarn.executor.memoryOverhead 4096
spark.yarn.driver.memoryOverhead   8192
```

* [memoryOverhead issue in Spark][3]

### memory

定义单个driver或者executor可以使用的总内存

```sh
spark.executor.memory 4G
spark.driver.memory   4G
```

### cores

定义最高同时并发tasks的多少.同时也影响总内存的使用,如果定义的内存使用是12G,并行度是3,那么每个tasks可以分到的内存**大概**是4G

```sh
spark.executor.cores  4
spark.driver.cores    4
```

### spark在内存不够的时候如果在大规模计算

[内存有限的情况下 Spark 如何处理 T 级别的数据][2]

---

[1]: https://gsamaras.wordpress.com/code/spark-container-exited-with-a-non-zero-exit-code-143/
[2]: https://www.zhihu.com/question/23079001/answer/23569986
[3]: https://gsamaras.wordpress.com/code/memoryoverhead-issue-in-spark/
