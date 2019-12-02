# Ambari

## FAQ

### 导出所有配置文件

想要导出Ambari所有的配置,或者指定机器的配置,可以使用[这里][1]的方式进行导出

### 停机更新服务后重启后Safe mode is ON

根据[Ambari Name Node Startup Fails when safe mode is on][2],应该去命令行将safemode关闭`sudo -u hdfs hdfs dfsadmin -safemode leave`

---

[1]: https://stackoverflow.com/a/46552729/7152658
[2]: https://stackoverflow.com/a/29223650/7152658
