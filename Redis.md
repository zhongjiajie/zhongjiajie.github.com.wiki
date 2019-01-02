# Redis

## 文档

* [Redis doc zh][4]: 最全
* [Redis中文官网][1]： 官网
* [Redis中文网][2]
* [Redis命令参考简体中文版][3]

## Redis基础知识

* 清空命令: `flushdb`clears currently active database, `flushall`clears all the existing databases
* `keys *`: 可以查看当前数据库的全部keys,方便但是如果key过多会导致redis锁住且cpu飙升

### 查看内部信息相关

* `type <key>`: 查看key的类型
* `ttl <key>`: Returns the remaining time(*seconds*) to live of a key that has a timeout,*Time complexity: O(1)*
  * 返回非`-1`或者`-2`的值,代表key还剩下的时间*seconds*
  * The command returns `-2` if the key does not exist.(Starting with Redis 2.8)
  * The command returns `-1` if the key exists but has no associated expire.(Starting with Redis 2.8)
* `pttl <key>`: Returns the remaining time(*milliseconds*) to live of a key that has a timeout,*Time complexity: O(1)*,其他的和`ttl`类似

## 危险命令及处理

redis中比较危险的命令有`keys *; flushdb; flushall;`,因为`keys *`会导致redis锁住且cpu占有量飙升,`flushdb flushall`会删除当前或者全部的数据库,处理方式为在`redis.conf`的`security`部分重命名这些危险命令

```shell
# 禁用命令
renamed-command KEYS     ""
renamed-command FLUSHALL ""
renamed-command FLUSHDB  ""
renamed-command CONFIG   ""
# 命令重命名 将下面的 xxxxxxxxxxxxxxxxxxxxxxxx 换成随机字符串
renamed-command KEYS     "xxxxxxxxxxxxxxxxxxxxxxxx"
renamed-command FLUSHALL "xxxxxxxxxxxxxxxxxxxxxxxx"
renamed-command FLUSHDB  "xxxxxxxxxxxxxxxxxxxxxxxx"
renamed-command CONFIG   "xxxxxxxxxxxxxxxxxxxxxxxx"
```

### sentinel

* [redisdoc-Sentinel][5]
* [Redis Sentinel配置小记][6]

#### sentinel集群failover过程

一次failover的过程如下：

* 由sentinel主动发起failover或者发现主服务器已经进入客观下线状态
* sentinel对我们的当前纪元(epoch)进行自增，并尝试在这个纪元中当选为此次failover的总指挥
* 如果当选失败，那么在设定的故障迁移超时时间的两倍之后，重新尝试当选。如果当选成功，那么执行以下步骤
* 选出一个从redis实例，并将它升级为主redis实例
* 向被选中的从redis实例发送 SLAVEOF NO ONE 命令，让它转变为主redis实例
* 通过发布与订阅功能， 将更新后的配置传播给所有其他 Sentinel ， 其他 Sentinel 对它们自己的配置进行更新
* 向已下线主服务器的从服务器发送SLAVEOF命令， 让它们去复制新的主服务器
* 当所有从redis实例都已经开始复制新的主redis实例时， 领头Sentinel 终止这次故障迁移操作

## 数据导入导出

* [Redis Mass Insertion][7]： 快速大规模导入redis
  * [import data from mysql to redis][8]： mass insertion例子，该例子的是LINUX系统的例子，win下要将所有命令改成\r\n包括最后一个。windows和linux的换行不一样，mass insertion用到了换行（\n, \r\n）,可以通过通信协议看看是不是想要的格式
  * [How to use Redis mass insertion][9]： `hexdump -C`检测格式是否自己想要的。`echo -n '*3\r\n$3\r\nset\r\n$3\r\nkey\r\n$5\r\nvalue\r\n' | hexdump -C`

## 数据建模示例

* [Is Redis just a cache][10]： 根据StackOverflow场景的Redis的示例
* [Redis modeling reservations][11]： 预定酒店样例 查找一定时间内可以预定酒店的空房
* [MySQL to Redis - Import and Model][12]： MySQL的查询要怎样用Redis实现
* [COUNT and SEARCH in REDIS hashes HMSET][13]

## HA

### sentinel-HA

* [使用Docker Compose部署基于Sentinel的高可用Redis集群][14]： 对应[github-redis-cluster][15]。定义了**master slave sentinel**各一个，可以通过 `docker-compose scale` 进行扩容
* [Redis Clustering With Redis Sentinel On Docker][16]： 参照阿里云容器团队实现

## FAQ

### 编码

* `redis-cli --raw`: 解决redis客户端中文编码显示问题

### 常用命令

* redis关闭、重启、开启

  ```shell
  /etc/init.d/redis-server stop
  /etc/init.d/redis-server start
  /etc/init.d/redis-server restart
  ```

* redis不能远程访问
  * Version 3.2之前：/etc/redis/redis.conf 下注释bind 127.0.0.1 ::1
  * Version 3.2之后：在上面的基础上，修改protected-mode no

* 删除key

```shell
# 删除当前数据库中的所有Key
flushdb
# 删除所有数据库中的key
flushall

# 批量删除特定
# 没有提供指定的命令，但可以和liunx下的xargs命令混搭
redis-cli keys pattern | xargs redis-cli del
# redis 需要密码
redis-cli -a password keys pattern | xargs redis-cli -a password del
# 批量删除指定的数据库
redis-cli -n 0 keys pattern | xargs redis-cli -n 0 del
```

* 切换数据库

```shell
select 0/1/2/3/4/5
```

### 为什么单线程的redis比多线程的memcheched效率高

redis完全基于内存,单线程避免了上下文切换的性能消耗,多路复用非堵塞io

## Ref

* [Redis doc zh][4]: 最全
* [Redis中文官网][1]： 官网
* [Redis中文网][2]
* [Redis命令参考简体中文版][3]
* [redisdoc-Sentinel][5]
* [Redis Sentinel配置小记][6]
* [Redis Mass Insertion][7]
* [import data from mysql to redis][8]
* [How to use Redis mass insertion][9]
* [Is Redis just a cache][10]
* [Redis modeling reservations][11]
* [MySQL to Redis - Import and Model][12]
* [COUNT and SEARCH in REDIS hashes HMSET][13]
* [使用Docker Compose部署基于Sentinel的高可用Redis集群][14]
* [github-redis-cluster][15]
* [Redis Clustering With Redis Sentinel On Docker][16]

[1]: http://www.redis.cn/
[2]: http://www.redis.net.cn/
[3]: https://redis.readthedocs.io/en/2.6/index.html
[4]: http://redisdoc.com/
[5]: http://redisdoc.com/topic/sentinel.html
[6]: http://debugo.com/redis-sentinel/
[7]: https://redis.io/topics/mass-insert
[8]: https://baijian.github.io/2013/10/12/import-data-from-mysql-to-redis.html
[9]: https://stackoverflow.com/questions/13195341/how-to-use-redis-mass-insertion
[10]: https://stackoverflow.com/questions/10137857/is-redis-just-a-cache
[11]: https://stackoverflow.com/questions/36825929/redis-modeling-reservations
[12]: https://stackoverflow.com/questions/18997912/mysql-to-redis-import-and-model
[13]: https://stackoverflow.com/questions/14071517/count-and-search-in-redis-hashes-hmset
[14]: https://yq.aliyun.com/articles/57953?do=login&do=login&do=login&accounttraceid=8ce687ea-a1c5-40cd-8e2f-3057722bb821
[15]: https://github.com/AliyunContainerService/redis-cluster
[16]: https://medium.com/@mustafa.ileri/redis-clustering-with-redis-sentinel-on-docker-1090ab876f97
