# Linux 相关概念

## 各种压缩包的区别

* [What's the difference between .tar.gz and .gz, or .tar.7z and .7z](https://askubuntu.com/questions/122141/whats-the-difference-between-tar-gz-and-gz-or-tar-7z-and-7z): windows里面归档（多个文件合成一个文件）和压缩是一起的，但是linux里面归档和压缩是分开的，tar只负责归档，gzip只负责压缩，所以要实现归档也压缩，就要先 tar 再 gzip，所以最后的文件是`.tar.gz`

* Linux关机顺序:
  * `who`: 查看有没有其他用户登录
  * `sync`: 为了加快对磁盘文件的读写速度，位于内存中的文件数据不会立即同步到磁盘上，因此关机之前需要先进行 sync 同步操作
  * `shutdown`: `shutdown [-krhc] 时间 [信息]`

## 时间和时区

操作系统通过如下内容确定时间：时间数值、时间标准、时区和夏令时调节(中国已经废止).

* 时钟分类: Linux 时钟分为**系统时钟**(System Clock)和**硬件时钟**(Real Time Clock,简称 RTC)
* 硬件时钟: 由主板电池供电的时钟,可以在BIOS进行设置,仅能保存年月日时分秒这些
* 时间标准: 时间有两个标准,**localtime**以及**UTC**.UTC 是与时区无关的全球时间标准,localtime 标准则依赖于当前时区
* 硬件时间: `timedatectl set-local-rtc 1`将硬件时间设成localtime,`timedatectl set-local-rtc 0`将硬件时间设成UTC
* 设置系统时间: `timedatectl set-time "2012-10-30 18:17:16"`