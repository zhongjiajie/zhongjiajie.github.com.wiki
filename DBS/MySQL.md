# MySQL

## 文档

[MySQL document][13]

## 配置相关

* 通过conf文件[配置编码][2]

```cnf
[mysqld]
# 服务端编码
character-set-server=utf8
collation-server=utf8_general_ci

[client]
default-character-set=utf8

[mysql]
default-character-set=utf8
```

* 设置sql模式,是否跳过动态名

```sh
[mysqld]
# 是否允许group by select 别的字段
sql-mode="STRICT_TRANS_TABLES,NO_AUTO_CREATE_USER,NO_ENGINE_SUBSTITUTION"
skip-name-resolve
```

### 客户端相关设置

* 想要客户端不输出表头和框框[How can I suppress column header output for a single SQL statement][10]: 链接的时候加上`-sN`参数,其中`-N is --skip-column-names -s --silent`例如:`mysql -sN -uroot -pmysql`

## 数据类型

### 整型

* 类型声明里面的`int(5)`代表的意思.`INT is always four bytes wide.The 5 is the "display width"`[What does INT(5) in mysql mean][6]

### 字符

* mysql中varchar类型最大是多少(这是一个复杂的问题)[What is the MySQL VARCHAR max size][8]
  * **Keep in mind that MySQL has a maximum row size limit**: The internal representation of a MySQL table has a maximum row size limit of **65,535** bytes, not counting BLOB and TEXT types. BLOB and TEXT columns only contribute 9 to 12 bytes toward the row size limit because their contents are stored separately from the rest of the row. Read more about [Limits on Table Column Count and Row Size][14].
  * **Maximum size a single column can occupy, is different before and after MySQL 5.0.3**: Values in VARCHAR columns are variable-length strings. The length can be specified as a value from 0 to 255 before MySQL 5.0.3, and 0 to **65,535** in 5.0.3 and later versions. The effective maximum length of a VARCHAR in MySQL 5.0.3 and later is subject to the maximum row size (65,535 bytes(65K), which is shared among all columns) and the character set used.*However, note that the limit is lower if you use a multi-byte character set like utf8 or utf8mb4: VARCHAR(21844) CHARACTER SET utf8*
  * **Use TEXT types inorder to overcome row size limit.**: The four TEXT types are TINYTEXT, TEXT, MEDIUMTEXT, and LONGTEXT. These correspond to the four BLOB types and have the same maximum lengths and storage requirements.

### bool

mysql可以在ddl的时候设置bool类型,但是mysql解释器会将其转译成`tinyint(1)`,也可以使用`bit`类型实现,[参考][18]

## 数据导入导出

```sql
load data local infile 'c:/country.csv'
into table country
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows

-- 全部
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

### 备份和恢复

#### mysqldump

`mysqldump [OPTIONS] database [tables]`

mysqldump的基本用法: ``mysqldump [OPTIONS] database [tables]``,其中的一些可选项**OPTIONS**为:

* `-d; --no-data`: -d option means "without data", default false
* `--comments`: Add comments to dump file, default true
* `--create-options`: Include all MySQL-specific table options in CREATE TABLE statements, default true
* `--where`: Dump only rows selected by given WHERE condition
* `--compact`: Produce more compact output, default false. 让输出更加紧凑
* `--add-drop-table`: Add DROP TABLE statement before each CREATE TABLE statement, default true 但是使用了`--compact`参数之后就不会为false
* `--complete-insert`: Use complete INSERT statements that include column names, default false
* `--skip-add-drop-table`: Do not add a DROP TABLE statement before each CREATE TABLE statement, default false
* `--skip-add-locks`: Do not add locks, default false
* `--skip-comments`: Do not add comments to dump file, default false
* `--skip-extended-insert`: Turn off extended-insert, default false. 把多值插入改成追条插入
* `--lock-tables`: Lock all tables before dumping them
* `--lock-all-tables`: Lock all tables across all databases
* `--add-drop-database`:

如果想要导出全库的同时带有一个`drop database if exists <dbname>`以及`create database <dbname> if no exists`: `mysqldump --add-drop-database -uroot -pmysql --databases dbname`

* 备份 docker 中的 mysql 数据

```sh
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

## 索引

* `关于索引的比喻`: 索引就好比一本书的目录,它会让你更快的找到内容,显然目录(索引)并不是越多越好,假如这本书1000页,有500也是目录,它当然效率低,目录是要占纸张的,而索引是要占磁盘空间的
* `概念`:
* `mysql索引两种主要结构`:
  * `hash`: hash索引在mysql比较少用,他以把数据的索引以hash形式组织起来,因此当查找某一条记录的时候,速度非常快.但是因为是hash结构,每个键只对应一个值,而且是散列的方式分布.所以他并**不支持范围查找和排序**等功能.
  * `B+树`: b+tree是mysql使用**最频繁**的一个索引数据结构,数据结构以**平衡树**的形式来组织,因为是树型结构,所以更适合用来**处理排序 范围查找**等功能.相对hash索引,B+树在查找单条记录的速度虽然比不上hash索引,但是因为更适合排序等操作,所以他更受用户的欢迎.毕竟不可能只对数据库进行单条记录的操作.
* `常见的索引`:
  * `普通索引(INDEX)`: 最基本的索引,没有任何限制**可以有重复**,对数据按照索引的规则进行排序,加快查询速度.`ALTER TABLE table_name ADD INDEX index_name(column_name)`
  * `唯一索引(UNIQUE)`: 与**普通索引**类似,不同的就是,索引列的值必须**唯一**,但**允许有空值**.`ALTER TABLE table_name ADD UNIQUE(column_name)`
  * `主键索引(PRIMARY KEY)`: 它是一种特殊的唯一索引,**不允许有空值**.`ALTER TABLE table_name ADD PRIMARY KEY(column_name)`
  * `全文索引(FULLTEXT)`: 仅可用于`MyISAM`表,针对较大的数据,生成全文索引很耗时好空间.`ALTER TABLE table_name ADD FULLTEXT(column_name)`
  * `组合索引(INDEX)`: 为了更多的提高mysql效率可建立组合索引,遵循**最左前缀**原则.`ALTER TABLE table_name ADD INDEX index_name(column1, column2, column3)`
  * 主键和唯一索引的区别:
    * 主键是一种约束,唯一索引是一种索引,两者**本质**上是不同的
    * 主键创建后一定包含一个唯一性索引,称为主键索引
    * 一个表最多只能创建一个主键,但可以创建多个唯一索引
    * 主键更适合那些不容易更改的唯一标识,如自动递增列、身份证号
    * 主键可以被其他表引用为外键,而唯一索引不能
* 通过alter命令增加索引

  ```sql
  -- 创建主键
  alter table tablename add primary key (`column`);
  -- 创建unique索引
  alter table tablename add unique index (`key`);
  -- 创建普通索引
  alter table tablename add index index_name (`column`);
  -- 创建全局索引
  alter table tablename add fulltext (`column`);
  -- 添加多列索引
  alter table tablename add index index_name (`column1`, `column2`, `column3`);
  -- 删除key键 unique索引
  alter table tablename drop index `key`;
  ```

### 索引最佳实践

* [MySQL best practices to follow as a developer][22]

## DDL

### 用户及数据库

```sql
-- 新建用户并设置密码
create user 'username'@'localhost' identified by 'password';  -- 如果想要都能访问就 'username'@'%'
-- 刷新
flush privileges;
-- 新建数据库并指定数据库编码以及字符序 CHARSET指定数据库编码 COLLATE指定字符序
-- mysql的字符序遵从命名惯例。以_ci(表示大小写不敏感),以_cs(表示大小写敏感),以_bin(表示用编码值进行比较)
create database test DEFAULT CHARSET utf8 COLLATE utf8_general_ci;
```

### 创建表

通用的方式

```sql
CREATE [TEMPORARY] TABLE [IF NOT EXISTS] tbl_name
    (create_definition,...)
    [table_options]
    [partition_options]

CREATE [TEMPORARY] TABLE [IF NOT EXISTS] tbl_name
    [(create_definition,...)]
    [table_options]
    [partition_options]
    [IGNORE | REPLACE]
    [AS] query_expression

CREATE [TEMPORARY] TABLE [IF NOT EXISTS] tbl_name
    { LIKE old_tbl_name | (LIKE old_tbl_name) }
```

例子

```sql
CREATE TABLE person (
  number INT(11) AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255),
  birthday DATE
);
```

### 删除表

一般的语法

```sql
DROP [TEMPORARY] TABLE [IF EXISTS]
    tbl_name [, tbl_name] ...
    [RESTRICT | CASCADE]
```

### 外键约束

外键约束更新/删除一般有四个可选的参数`no action` `set null` `set default` `cascade`
`restrict`: 当在主键表中删除对应记录时,首先检查该记录是否有对应外键,如果有则不允许删除
`no action`: 表示不做任何操作
`set null`: 表示在外键表中将相应字段设置为null
`set default`: 表示设置为默认值
`cascade`: 表示`级联`操作，就是说，如果主键表中被参考字段更新，外键表中也更新，主键表中的记录被删除，外键表中改行也相应删除

外键`on cascade`约束,当对应主键表的字段改变时同时改变外键表中的字段,一般常用的为`on update cascade`(级联更新)和`on delete cascade`(级联删除)

* 级联更新: 当主键表中的记录更新时候更新外键表
* 级联删除: 当主键表中的记录删除时删除外键表

## DML

* insert 多条记录 `insert into table_name values (1),(2),(3),(4),(5);`
* Mysql条件语句in与or效率对比:
  * 如果in和or所在列*有索引或者主键*的话,or和in没啥差别,*执行计划*和执行时间都几乎一样
  * 如果in和or所在列*没有索引*的话,性能差别就很大了,in胜出

### 查看执行计划

查看sql语句的执行计划使用: `explain <sql-statement>`,返回字段对应的类型如下,[详情见][16]:

| Column        | JSON Name     | Meaning                                                                   |
| ------------- | ------------- | ------------------------------------------------------------------------- |
| id            | select_id     | The **SELECT** identifier                                                 |
| select_type   | None          | The **SELECT** type                                                       |
| table         | table_name    | The table for the output row                                              |
| partitions    | partitions    | The matching partitions                                                   |
| type          | access_type   | The join type **从好到差的连接类型为const、eq_reg、ref、range、indexhe和all** |
| possible_keys | possible_keys | The possible indexes to choose                                            |
| key           | key           | The index actually chosen                                                 |
| key_len       | key_length    | The length of the chosen key                                              |
| ref           | ref           | The columns compared to the index                                         |
| rows          | rows          | Estimate of rows to be examined                                           |
| filtered      | filtered      | Percentage of rows filtered by table condition                            |
| Extra         | None          | Additional information                                                    |

### 基本运算

* 整除: `5 div 2` = 2
* 取余: `5 mod 2` = 1
* 四舍五入: `round(1.5)` = 2
* 创建一个一定范围内的随机数: `floor(rand() * (<max> - <min> + 1)) + <min>`

### 相关函数

* `last_insert_id()`:表中含自增字段(auto_increment),向表insert一条记录后,可以调用`last_insert_id()`来获得最近insert的那行记录的自增字段值
  * 向含auto_increment字段的表中正常插入一条记录后,last_insert_id()会返回表中自增字段的当前值
  * 若在同一条insert语句中插入多行`insert into table_name(col_a, col_b) values('aa', 'bb'), ('aaa', 'bbb')`,则last_insert_id()返回的自增字段的"当前值"只在旧值的基础上加1,这与事实不符,应该会是增加插入的条数
  * 指定自增id的值后last_insert_id()的值不变,`insert into table_name(id, name) values(11, 'test3');`如果此时id是auto_increment但是值指定,则last_insert_id的值不变
  * 如果sql语句执行出错,事务因执行出错回滚,则last_insert_id()的值不会恢复到事务执行前的那个值
* order by rand(): You cannot use a column with RAND() values in an ORDER BY clause, because ORDER BY would evaluate the column multiple times.
* 日期加减相应的值: `date(date_add("date_time", INTERVAL -1 DAY))`
* select正则字段,mysql 8.0之前不支持,如果8.0之前需要使用可以通过`length`及`location`方法合并使用`select CAST(RIGHT(url, LENGTH(url) - 3 - LOCATE('&id=', url)) from table_name`

### 功能实现

* convert str to date: `str_to_date`

  ```sql
  select str_to_date('2017-10-01', '%Y-%m-%d') from dual;
  ```

* 监测mysql记录是否存在 best way to test if a row exists in a mysql table

```sql
select exists(select 1 from table_name where ...)
```

* 记录不存在insert存在update

```sql
# 指定插入的值
insert into table_name (a,b,c) values (1,2,3) on duplicate key update c=c+1;
# 从表中选择插入的值
insert into table_name (a,b,c) select a,b,c from table_name_1 on duplicate key update c=c+1;
```

### alter

```sql
------------------
-- 索引相关
------------------
-- 创建主键
alter table tablename add primary key (`column`);
-- 创建unique索引
alter table tablename add unique index (`key`);
-- 创建普通索引
alter table tablename add index index_name (`column`);
-- 创建全局索引
alter table tablename add fulltext (`column`);
-- 添加多列索引
alter table tablename add index index_name (`column1`, `column2`, `column3`);
-- 删除key键 unique索引
alter table tablename drop index `key`;

------------------
-- 表相关
------------------
-- 修改表名
alter table old_tablename rename to new_tablename;

------------------
-- 字段相关
------------------
-- 修改字段类型 modify 只改除了字段名的别的约束
alter table tablename modify column char(10);
alter table tablename modify column bigint not null default 100;  -- 改变字段类型 not null约束 默认值
-- 增加普通字段
alter table tablename add new_column varchar(10) not null default 'defaultValue';
-- 增加主键 增加唯一索引只需要将 primary key 改成
alter table tablename add id int unsigned not null auto_increment primary key;
-- 修改字段
alter table tablename change old_column new_column int not null;
-- 删除普通字段
alter table tablename drop column;
```

### update

```sql
# 更新单个字段
update table_name set col = val where col1 = 123
# 更新多个字段
update table_name set col1 = val1, col2 = val2 where col3 = 123;
# 多表联合更新
update table_name_1 t1, table_name_2 t2
set t1.col = t1.col + t2.col
where t1.col1 = '2017-09-20'
   and t2.col1='2017-09-19'
   and t1.uid = t2.uid;

update table_name_1 t1
inner join table_name_2 t2
  on t1.uid = t2.uid
set t1.col = t1.col + t2.col
where t1.col1 = '2017-09-20'
   and t2.col1='2017-09-19';
```

### replace

一个表建立了唯一索引,当我们再向这个表中使用已经存在的键值insert一条记录,那将会抛出一个主键冲突的错误。如果想要用新记录的值来覆盖原来的记录值。方法一是使用`delete`语句删除原先的记录,然后再使用insert新的记录。方法二是使用`replace`语句。

使用`replace`插入一条记录时,如果不重复,replace就和insert的功能一样,如果有重复记录,REPLACE就使用新记录的值来替换原来的记录值。使用REPLACE的最大好处就是可以将delete和insert合二为一,形成一个原子操作。这样就可以不必考虑在同时使用DELETE和INSERT时添加事务等复杂操作了。

**注意:**在使用REPLACE时,表中必须有唯一索引,而且这个索引所在的字段不能允许空值,否则REPLACE就和INSERT完全一样的

```sql
# 单条记录
replace into users (id,name,age) values(123, '赵本山', 50);
# 多条记录
replace into users(id, name, age) values(123, '赵本山', 50), (134,'mary',15);
```

## FAQ

* 使用mysqldump时报错 Warning: World-writable config file '/etc/mysql/my.cnf' is ignored,是使用 docker-compose 运行 mysql 的,在[这里][15]看到是配置文件的权限不对,对外部卷的配置文件进行修改 `sudo chmod 0644 /etc/mysql/my.cnf`,重启 mysql 后正常运行
* 用`load data infile`导入数据报错： **The MySQL server is running with the --secure-file-priv option so it cannot execute this statement**,最简单的方法是增加一个`local`关键字`load data local infile`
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
  ```

* 链接mysql时报错`MySQL无法连接[MySql Host is blocked because of many connection errors]`: 同一个ip在短时间内产生太多(超过mysql数据库max_connection_errors的最大值)中断的数据库连接而导致的阻塞,解决方法`mysqladmin flush-hosts -h192.168.1.1 -P3308 -uroot -ppassword`

### 程序出现了复杂sql

可以将复杂sql拆分成多个简单sql进行查询,例如统计里面有部分维度是空导致统计结果缺失,第一次查询可以先查询所有的维度,然后生成一个所有维度为key,0为value的Map,第二次查询统计数据库的值,然后更新这个Map得到最后的结果.

```java
Map<String, Long> hourStatsMap = new HashMap<>();
for (int i = 0; i <= 23; i++) {
    hourStatsMap.put(Integer.toString(i), 0L);
}

hourStats = appMonitorService.getHourStats(year, month, day, appId);
for (Map m : hourStats) {
    String key = m.get("hour").toString();
    Long count = (Long) m.get("count");
    hourStatsMap.put(key, count);
}
```

### 主键和唯一索引的区别

[difference-between-key-primary-key-unique-key-and-index-in-mysql][17]

* 主键不**能为空**,唯一所以可以为空
* 一张表只能定义**一个**主键,但是多个唯一索引

### in和exists的区别

**in**是把外表和内表作hash连接,而e**xists**是对外表作loop循环,每次loop循环再对内表进行查询.不能认为exists比in的效率高

* 如果查询的两个表大小相当,那么用in和exists差别不大
* 如果两个表中一个较小一个较大,则子查询表大的用exists,子查询表小的用in

### mysql累加和累减

可以将要累/减的主键自关联,并通过聚合得到累加/减的情况

#### 累加

```sql
-- 初始化
drop table if exists cum_demo;
CREATE TABLE cum_demo (id INT,money INT,starttime int,PRIMARY KEY (id));
insert into cum_demo(id,money,starttime) values (1,10, 201901),(2,20, 201902),(3,30, 201903),(4,40, 201904);
```

```sql
-- 自关联及其结果
select *
from cum_demo a
left outer join cum_demo b
  on a.starttime >= b.starttime;
```

```sql
-- 统计的结果
select a.starttime
     , sum(b.money) as asum
from cum_demo a
left outer join cum_demo b
  on a.starttime >= b.starttime
group by a.starttime
```

#### 累减

### ddl中的not null default和想象中的可能不太一样

看看[这个问题][19], 详细的解释有[这个][20], 但是如果插入多行记录中有null值就没问题,[见这里][21]

```sql
-- 创建一张有default value的表
create table table_name(
  id int,
  name varchar(100) not null,
  sex char(1) not null defalut 'M'
);

-- 下面的insert语句会报错 sex不能为null值 因为ddl中声明了不能为null
insert into table_name(id, name, sex) value(1, 'myName', null);
-- 正确的做法应该是用default关键字声明使用默认值 或者在table后面不加对应的字段
insert into table_name(id, name, sex) value(1, 'myName', default);
insert into table_name(id, name) value(1, 'myName');

-- 不会报错但是有2个warning
-- 这是另外一个问题了
-- 这时 mysqld 的配置问题 sql_mode 没有声明成 strict_all_tables, 声明了之后也会报错 见[21]
insert into table_name(id, name, sex) values(1, 'myName', 'F'), (2, 'yourName', null);

-- 如果想要实现我们预想的情况 可以写一个插入前的触发器 就能处理在插入前转换值了
CREATE TRIGGER `trg_table_name_sex_default_value` BEFORE INSERT ON `table_name`
  FOR EACH ROW
  BEGIN
    IF (NEW.`sex` IS NULL) THEN
      SET NEW.`sex` := (
        SELECT `COLUMN_DEFAULT`
        FROM `information_schema`.`COLUMNS`
        WHERE `TABLE_SCHEMA` = DATABASE()
          AND `TABLE_NAME` = 'table_name'
          AND `COLUMN_NAME` = 'sex'
      );
    END IF;
  END
-- 或者在应用的层名做 每次调用插入的时候先检查插入的字段是否有空值 有的话将其变成设置的默认值(推荐)
```

### 正则匹配

* 匹配数字: `[0-9]` 或者 `[[:digit:]]`
* 匹配前面多个数字: `[0-9]{10}` 或者 `[[:digit:]]{10}`

## Ref

* [st-How should I tackle --secure-file-priv in MySQL][1]
* [creating a random number using MYSQL][7]
* [best way to test if a row exists in a mysql table][9]
* [Mysqldump: create column names for inserts when backing up][11]

[1]: https://stackoverflow.com/a/40630313/7152658
[2]: https://stackoverflow.com/a/34892718/7152658
[3]: https://stackoverflow.com/a/10762399/7152658
[4]: https://stackoverflow.com/a/7745635/7152658
[5]: http://sangei.iteye.com/blog/2359584
[6]: https://stackoverflow.com/a/8892393/7152658
[7]: https://stackoverflow.com/a/14798686/7152658
[8]: https://stackoverflow.com/questions/13506832/what-is-the-mysql-varchar-max-size
[9]: https://stackoverflow.com/a/1676573/7152658
[10]: https://stackoverflow.com/a/20887040/7152658
[11]: https://stackoverflow.com/a/5467583/7152658
[13]: https://dev.mysql.com/doc/
[14]: https://dev.mysql.com/doc/refman/5.7/en/column-count-limit.html
[15]: https://ubuntuforums.org/showthread.php?t=1811158
[16]: https://dev.mysql.com/doc/refman/8.0/en/explain-output.html
[17]: https://stackoverflow.com/questions/3844899/difference-between-key-primary-key-unique-key-and-index-in-mysql
[18]: https://stackoverflow.com/a/289759/7152658
[19]: https://stackoverflow.com/questions/26023246/inserting-null-into-not-null-columns-with-default-value
[20]: https://stackoverflow.com/a/41927048/7152658
[21]: https://www.noelherrick.com/blog/mysql-quirk-not-null-defaults
[22]: https://wpdatatables.com/mysql-best-practices/
