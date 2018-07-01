# MongoDB

## 第三方简单教程

* [菜鸟驿站MongoDB][3]
* [易百MongoDB][4]

## MongoDB官方文档

[The MongoDB 3.4 Manual][1]

## SDK 开发教程

* [pymongo][2]

## 备份和恢复

* [mongodb 备份、还原、导入、导出简单操作][5]

  ```shell
  # 一般常用的备份命令格式
  mongodump -h IP --port 端口 -u 用户名 -p 密码 -d 数据库 -o 文件存在路径
  # 常用命令格式 还原数据库
  mongorestore -h IP --port 端口 -u 用户名 -p 密码 -d 数据库 --drop 文件存在路径
  # mongoexport导出表 者表中部分字段
  mongoexport -h IP --port 端口 -u 用户名 -p 密码 -d 数据库 -c 集合名 -f 字段
  # mongoimport导入表，或者表中部分字段
  mongoimport -h IP --port 端口 -u 用户名 -p 密码 -d 数据库 -c 集合名 --upsert --drop 文件名
  ```

## 增删改查

* 实现sql的`group by sort`[MongoDB – group, count and sort example][6]

## Ref

* [mongodb 备份、还原、导入、导出简单操作][5]
* [MongoDB – group, count and sort example][6]

[1]: https://docs.mongodb.com/manual/
[2]: http://api.mongodb.com/python/current/tutorial.html
[3]: http://www.runoob.com/mongodb/mongodb-tutorial.html
[4]: http://www.yiibai.com/mongodb/mongodb_quick_guide.html
[5]: https://segmentfault.com/a/1190000006236494
[6]: https://www.mkyong.com/mongodb/mongodb-group-count-and-sort-example/