# MySQL

## 配置相关

* 通过conf文件[配置编码][2]

```shell
[mysqld]
# 服务端编码
character-set-server=utf8
collation-server=utf8_general_ci
# 是否允许group by select 别的字段
sql-mode="STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION"
skip-name-resolve

[client]
default-character-set=utf8

[mysql]
default-character-set=utf8
```

## 基础知识

* insert 多条记录 `insert into table_name values (1),(2),(3),(4),(5);`
* mysql 建表语句

```sql
create table table_name(
  col1 int AUTO_INCREMENT PRIMARY KEY,
)
```

## 数据导入导出

```sql
load data local infile 'c:/country.csv'
into table country
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows

# 全部
LOAD DATA [LOW_PRIORITY | CONCURRENT] [LOCAL] INFILE 'file_name'
    [REPLACE | IGNORE]
    INTO TABLE tbl_name
    [PARTITION (partition_name [, partition_name] ...)]
    [CHARACTER SET charset_name]
    [{FIELDS | COLUMNS}
        [TERMINATED BY 'string']
        [[OPTIONALLY] ENCLOSED BY 'char']
        [ESCAPED BY 'char']
    ]
    [LINES
        [STARTING BY 'string']
        [TERMINATED BY 'string']
    ]
    [IGNORE number {LINES | ROWS}]
    [(col_name_or_user_var
        [, col_name_or_user_var] ...)]
    [SET col_name={expr | DEFAULT},
        [, col_name={expr | DEFAULT}] ...]
```

## 相关应用

* 备份mysql
  * 仅备份表结构
  ```shell
  # The -d option means "without data"
  mysqldump -d -u <username> -p<password> -h <hostname> <dbname>
  ```
  * 备份表结构和数据
  ```shell
  mysqldump -u <username> -p<password> -h <hostname> <dbname>
  ```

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

* convert str to date

  * `str_to_date`

  ```sql
  select str_to_date('2017-10-01', '%Y-%m-%d') from dual;
  ```

## FAQ

* 使用mysqldump时报错 Warning: World-writable config file '/etc/mysql/my.cnf' is ignored，是使用 docker-compose 运行 mysql 的，在[这里](https://ubuntuforums.org/showthread.php?t=1811158)看到是配置文件的权限不对，对外部卷的配置文件进行修改 `sudo chmod 0644 /etc/mysql/my.cnf`,重启 mysql 后正常运行
* 用`load data infile`导入数据报错： **The MySQL server is running with the --secure-file-priv option so it cannot execute this statement**，最简单的方法是增加一个`local`关键字`load data local infile`
* `local data local infile`报错：`The used command is not allowed with this MySQL version` [MySQL: Enable LOAD DATA LOCAL INFILE][3]
* 查看mysql的警告： `show warnings;`
* 求表里分组的最大值的记录: [SQL select only rows with max value on a column][4]
  * 如果要求的只有两列数据
    ```sql
    select id
         , max(rev)
    from yourtable
    group by id
    ```
  * 如果除了分组列和值列还有别的列
    ```sql
    select a.id
         , a.rev
         , a.contents
    from yourtable a
    inner join
    (
        select id
             , max(rev) rev
        from yourtable
        group by id
    ) b
      on a.id = b.id
      and a.rev = b.rev

    -- left joining with self, tweaking join conditions and filters
    -- 较快
    select a.*
    from yourtable a
    left outer join yourtable b
      on a.id = b.id
      and a.rev < b.rev
    where b.id is null

    ----------------------------------------
    -- 额外的方式
    ----------------------------------------
    -- 关联子查询 (较慢,有max)
    select name,course,score
    from yourtable a
    where rev =
    (
      select max(rev)
      from yourtable b
      where a.id = b.id
    )
    -- no exists
    select *
    from yourtable a
    where not exists
    (
      select 1
      from yourtable b
      where a.id = b.id
        and a.score < b.score
    );
    ```
* 查看表里的`top n`条记录,[MySQL获取分组后的TOP 1和TOP N记录][5]
  ```sql
  -- 数据分析较小的话直接用union all将多个分组的值拼接起来
  select name,course,score from test1 where course='语文' order by score desc limit 2
  union all
  select name,course,score from test1 where course='数学' order by score desc limit 2
  union all
  select name,course,score from test1 where course='英语' order by score desc limit 2

  -- 
  ```

## Ref

* [st-How should I tackle --secure-file-priv in MySQL][1]
* [st-How to set character_set_database and collation_database to utf8 in my.ini][2]
* [MySQL: Enable LOAD DATA LOCAL INFILE][3]
* [SQL select only rows with max value on a column][4]
* [MySQL获取分组后的TOP 1和TOP N记录][5]

[1]: https://stackoverflow.com/a/40630313/7152658
[2]: https://stackoverflow.com/a/34892718/7152658
[3]: https://stackoverflow.com/a/10762399/7152658
[4]: https://stackoverflow.com/a/7745635/7152658
[5]: http://sangei.iteye.com/blog/2359584
