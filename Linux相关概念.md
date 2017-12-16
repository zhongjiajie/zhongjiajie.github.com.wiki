# Linux 相关概念

## 各种压缩包的区别

* [What's the difference between .tar.gz and .gz, or .tar.7z and .7z](https://askubuntu.com/questions/122141/whats-the-difference-between-tar-gz-and-gz-or-tar-7z-and-7z): windows里面归档（多个文件合成一个文件）和压缩是一起的，但是linux里面归档和压缩是分开的，tar只负责归档，gzip只负责压缩，所以要实现归档也压缩，就要先 tar 再 gzip，所以最后的文件是`.tar.gz`