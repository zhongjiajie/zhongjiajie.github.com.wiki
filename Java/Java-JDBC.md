# Java-JDBC

## FAQ

### '0000-00-00 00:00:00' can not be represented as java.sql.Timestamp error

如果timestamp中有非法的值，如'0000-00-00 00:00:00'使用`java.sql.Timestamp`时会出现转化的情况，这时可以在java-jdbc链接中增加`zeroDateTimeBehavior=convertToNull`实现将其转化成空处理。完成的JDBC如下`jdbc:mysql://yourserver:3306/yourdatabase?zeroDateTimeBehavior=convertToNull`，详情参考[这里][1]

---

[1]: https://stackoverflow.com/a/11133893/7152658
