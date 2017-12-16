# MySQL

## 基础知识

* insert 多条记录 `insert into table_name values (1),(2),(3),(4),(5);`
* mysql 建表语句

```sql
create table table_name(
  col1 int AUTO_INCREMENT PRIMARY KEY,
)
```

## 相关应用

* 备份 docker 中的 mysql 数据

```shell
#!/bin/bash
backupDir=/srv/mysql/backupDir
backupDate=$(date +%Y%m%d)
backupKeepday=30

if [ ! -d $backupDir ]; then
  mkdir $backupDir
fi

find $backupDir/*.gz -ctime +$backupKeepday -delete

docker exec mysql \
sh -c 'exec mysqldump test -uroot -p"$MYSQL_ROOT_PASSWORD"' \
| gzip -c > $backupDir/$backupDate.gz
```

## FAQ

* 使用mysqldump时报错 Warning: World-writable config file '/etc/mysql/my.cnf' is ignored，是使用 docker-compose 运行 mysql 的，在[这里](https://ubuntuforums.org/showthread.php?t=1811158)看到是配置文件的权限不对，对外部卷的配置文件进行修改 `sudo chmod 0644 /etc/mysql/my.cnf`,重启 mysql 后正常运行

* 查看mysql的警告： `show warnings;`