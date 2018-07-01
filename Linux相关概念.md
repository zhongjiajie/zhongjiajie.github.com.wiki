# Linux 相关概念

## 各种压缩包的区别

* [What's the difference between .tar.gz and .gz, or .tar.7z and .7z](https://askubuntu.com/questions/122141/whats-the-difference-between-tar-gz-and-gz-or-tar-7z-and-7z): windows里面归档（多个文件合成一个文件）和压缩是一起的，但是linux里面归档和压缩是分开的，tar只负责归档，gzip只负责压缩，所以要实现归档也压缩，就要先 tar 再 gzip，所以最后的文件是`.tar.gz`

* Linux关机顺序:
  * `who`: 查看有没有其他用户登录
  * `sync`: 为了加快对磁盘文件的读写速度，位于内存中的文件数据不会立即同步到磁盘上，因此关机之前需要先进行 sync 同步操作
  * `shutdown`: `shutdown [-krhc] 时间 [信息]`