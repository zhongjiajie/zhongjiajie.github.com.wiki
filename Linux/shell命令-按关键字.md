# shell命令-按关键字

## curl

* curl的部分参数:
  * `-i`: 显示全部信息
  * `-l`: 只显示头部信息
  * `-v`: 显示get请求全过程解析
* curl模拟get请求: `curl -XGET 127.0.0.1/api`
* curl模拟post请求
  * 接收键值对参数: `curl -XPOST 127.0.0.1/api -d "param1=value1&param2=value2"`
  * 接收json格式参数: `curl -XPOST 127.0.0.1/api -H "Content-type: application/json" -d '{"param1":"value1","param2": "value2"}'`

## ls

列出当前目录下的文件及文件夹`ls`,列出指定目录的文件或文件夹`ls /path/to/folder`

常用选项:

* `-l`: 以长格式显示列出文件或文件夹的详细信息
* `-S`: 按照文件由小到大排序,默认是降序排列,如果想要升序用`-rS`
* `-h`: 将文件或文件夹的大小转换成更加易读的格式,如 K M G
* `-t`: sort by modification time,newest first

## date

日期函数

常用选项:

* `date`: 获取当前时间
* `date +%s`: 获取当前时间,格式转成秒
* `date -d "+10 days"`: 当前时间10天后

## head

查看文件前面部分

* `head <file_name>`: 查看 file_name 文件的前面部分,默认是10行
* `head -n15 <file_name>`: 指定查看 file_name 的前15行
* `head <file_name_1> <file_name_2>`: 查看 file_name_1 file_name_2 两个文件的前10行,其中文件的分类用`==> file_name <==`
* `head -c15 <file_name>`: 查看 file_name 前15个字符,可以直接用k做单位, `head -c 5k <file_name>`
* `ls | head`: 结合ls查看前面的对象,默认查看前10个, 可以结合ls的命令做出更加多元化的变化`ls -lht | head`查看最近的10个文件

## tail

查看文件的结尾部分

```sh
# 查看文件倒数 100 行
tail -100 fileName.log
# 实时监听文件写入
tail -f file_name.log
# 查看文件的倒数 100 行 并实时监听
tail -100f fileName.log
```

## crontab

* 列出crontab任务: `crontab -l`
* 编辑crontab任务: `crontab -e`
* crontab任务的一般格式:

  ```sh
  {minute} {hour} {day-of-month} {month} {day-of-week} {full-path-to-shell-script}
    minute: 区间为 0-59
    hour: 区间为0-23
    day-of-month: 区间为0-31
    month: 区间为1-12. 1是1月. 12是12月.
    day-of-week: 区间为0-7. 周日可以是0或7.
  # 1 0 * * * /root/bin/run.sh  每天00:01运行
  # 1 0 * * 1,2,3,4,5 /root/bin/run.sh  Mon-Fri的00:01运行
  # 1 0 * * 1-5 /root/bin/run.sh  Mon-Fri的00:01运行
  # */5 * * * * /root/bin/run.sh  每5分钟运行
  # @reboot 开机的时候运行
  ```

## grep

grep, egrep, fgrep, rgrep - print lines matching a pattern

```sh
SYNOPSIS
       grep [OPTIONS] PATTERN [FILE...]
       grep [OPTIONS] [-e PATTERN]...  [-f FILE]...  [FILE...]
```

```sh
# 查找文件
grep 'test' jvm.log
# 多文件查找
grep 'test' jvm.log gc.log
# 在指定目录下查找所有符合关键字的文件 -r -n
grep 'test' /home/admin/ -r -n
# grep 中OR 匹配 \| : 注意转义
grep 'pattern1\|pattern2' jvm.log
grep '\(pattern1\|pattern2\)' jvm.log
```

## find

查找内容

* `-name`: 查找名称

* `find . -name '.py'`: 查找文件夹下面所有py结尾的文件
* `find . -name '.py' | xargs wc -l | sort -nr | head -n 30`: 查看文件夹下py文件行数前30行数和相对路径
* `find /path -type d -ctime +10`: 查看指定路径下创建时间是1天前的文件夹

## sort

按照字段排序,默认第一个字段

* `-n, --numeric-sort`: compare according to string numerical value,将内容看成数字,不然会出现 '99'>'999'的情况
* `-r, --reverse`: reverse the result of comparisons
* `-k, --key=KEYDEF`: sort via a key; KEYDEF gives location and type

相关的options为:

* `-i`: --ignore-case 不区分大小写查找(默认区分大小写grep)
* `-A`: --after-context=NUM 在匹配到的行里面向后查找行数`grep -A <num> 'pattern' filename`
* `-B`: --before-context=NUM 在匹配到的行里面向前查找行数`grep -B <num> 'pattern' filename`
* `-C`: --context=NUM 在匹配到的行里面前后查找行数`grep -C <num> 'pattern' filename`
* `-v`: --invert-match 实现 NOT 操作`grep -v 'not-in-pattern' filename`
* `-E`: --extended-regexp 扩展为正则表达式,此时可以直接用|实现or功能
* `-e`: 实现 and 同一个行匹配多个项目
* `-r -R`: --recursive --dereference-recursive 两个一般同时使用,查看目录多个文件的匹配结果,一般和`-n`一起用`grep -rn 'pattern' /path/to/find`
* `-c`: --count 统计文本或者文件中匹配中的字符串数量`grep -c 'pattern' filename`
* `-n`: --line-number 查看匹配中的行号 从1开始`grep -n 'pattern' filename`
* `-q`: --quiet, --silent,静默输出如果命令运行成功返回0,失败则返回非0值.一般用于条件测试`grep -q 'pattern' filename`

## rsync

```sh
NAME
       rsync - a fast, versatile, remote (and local) file-copying tool
SYNOPSIS
       Local:  rsync [OPTION...] SRC... [DEST]

       Access via remote shell:
         Pull: rsync [OPTION...] [USER@]HOST:SRC... [DEST]
         Push: rsync [OPTION...] SRC... [USER@]HOST:DEST

       Access via rsync daemon:
         Pull: rsync [OPTION...] [USER@]HOST::SRC... [DEST]
               rsync [OPTION...] rsync://[USER@]HOST[:PORT]/SRC... [DEST]
         Push: rsync [OPTION...] SRC... [USER@]HOST::DEST
               rsync [OPTION...] SRC... rsync://[USER@]HOST[:PORT]/DEST

       Usages with just one SRC arg and no DEST arg will list the source files instead of copying.
```
