# HIVE基础

* [what is transient_lastDdlTime - Hive lastDdlTime][1]
* [HIVE 基础介绍][2]

## FAQ

### hive中没有移除运行时的stage文件夹

* [Hive queries generating mismanaged staging directories][3]
* [hive overwrite directory move process as distcp][4]
* ["INSERT OVERWRITE" query is very slow because it creates one "distcp" per file to copy data from staging directory to target directory][5]: 相关的jira ticket
* [hive产生很多.staging_hive文件][6]

```xml
<property>
    <name>hive.exec.stagingdir</name>
    <!-- 或者使用 <value>/tmp/staging/.hive-staging</value> -->
    <value>${hive.exec.scratchdir}/.hive-staging</value>
</property>
```

* 如果是spark on yarn,调用了hive的接口,可以将上面的配置写入`spark-hive-site-override`
* 如果私用的是beeline/hive-cli,可以使用`beeline --hiveconf hive.exec.stagingdir=/tmp/{myusername}/path/to`完成设置

---

[1]: http://mail-archives.apache.org/mod_mbox/hive-user/201601.mbox/%3C027201d148d4$548c6a10$fda53e30$@peridale.co.uk%3E
[2]: https://mp.weixin.qq.com/s?__biz=MzIzODExMDE5MA==&mid=2694182433&idx=1&sn=687b754cddc7255026434c683f487ac0&scene=21
[3]: https://stackoverflow.com/a/35583803/7152658
[4]: https://stackoverflow.com/a/35583367/7152658
[5]: https://issues.apache.org/jira/browse/HIVE-11940
[6]: https://my.oschina.net/cjun/blog/800603