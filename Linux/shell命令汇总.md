# shell命令汇总

## shell基础

### 配置相关

#### 避免`删除` `复制` `移动`命令的误操作

```sh
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'
```

#### source global definitions

```sh
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi
```

#### 设置环境变量

* `PATH=$PATH:/path/to/bin`: 控制台中设置，不赞成这种方式，因为他只对当前的shell 起作用，换一个shell设置就无效了
* 修改`/etc/profile`文件`export PATH="$PATH:/NEW_PATH"`如果你的计算机仅仅作为开发使用时推存使用这种方法，因为所有用户的shell都有权使用这个环境变量，可能会给系统带来安全性问题。这里是针对所有的用户的，所有的shell
* 修改`~/.bashrc`文件`export PATH="$PATH:/NEW_PATH"`:可以把使用这些环境变量的权限控制到用户级别，这里是针对某一特定的用户，如果你需要给某个用户权限使用这些环境变量，你只需要修改其个人用户主目录下的 .bashrc文件就可以了

#### 修改主机名

* centos7 or ubuntu: `hostnamectl status`查看主机名相关命令,`sudo hostnamectl --static set-hostname <host-name>`永久修改主机名,不需要重启,注销重新登录就能看到主机名变化了

### 链接

`ln -s src dest`: 在dest建立src的软连接，src文件丢失会影响dest文件
`ln src dest`: 在dest建立src的硬链接，src和dest的各项属性相同

### shell脚本的特殊参数

| 符号 | 含义                                                        |
| ---- | ----------------------------------------------------------- |
| $0   | shell脚本名称                                               |
| $1   | 第一个参数                                                  |
| $`n` | 第n个参数                                                   |
| $#   | 脚本的参数个数                                              |
| $*   | 以一个单字符串显示所有向脚本传递的参数                      |
| $$   | 脚本运行的当前进程ID号                                      |
| $!   | 后台运行的最后一个进程的ID号                                |
| $@   | 与$*相同，但是使用时加引号，并在引号中返回每个参数          |
| $?   | 显示最后命令的退出状态。0表示没有错误，其他任何值表明有错误 |

### if

shell 编程中使用到得if语句内常用的判断参数(如果是否的话,在下面的语句前面增加`!`就行了,**注意空格**)

* `-eq` 等于
* `-ne` 不等于
* `-gt` 大于
* `-lt` 小于
* `-le` 小于等于
* `-ge` 大于等于
* `-z` 空串: `if [[ -z "$test" ]]`
* `=` 两个字符相等
* `!=` 两个字符不等
* `-n` 非空串
* `-e` 判断文件是否存在 `if [ -e filename ]`
* `-d` 判断文件件是否存在 `if [ -d foldername ]`

下面是`if elif else fi`的语法

```sh
if [ "$A" = "GS" ]; then
  echo "yes"
elif [ "$A" = "UC" ]; then
  echo "no"
else
  echo  "your are wrong"
fi
```

如果`if`中要有判断条件

```sh
# || &&
if [ "$option" = "Y" ] || [ "$option" = "y" ]; then
    echo "Entered $option"
fi
```

### case

```sh
case 值 in
模式1)
    command1
    command2
    command3
    ;;
模式2）
    command1
    command2
    command3
    ;;
*)
    command1
    command2
    command3
    ;;
esac
```

* `case`后为取值，值后为关键字`in`，接下来是匹配的各种模式，每一模式最后必须以右括号结束
* 其中模式支持正则表达式,正则的字符对应如下:

| 字符  | 代表的意义              |
| ----- | ----------------------- |
| *     | 任意字串                |
| ?     | 任意字元                |
| [abc] | a, b, 或c三字元其中之一 |
| [a-n] | 从a到n的任一字元        |
| \|    | 多重选择                |

### 变量替换

linux bash shell之变量替换语法: `:-` `-` `:=` `=` `:?` `?` `:+` `+` =?句法,详见[Parameter Expansion][15]

* `${parameter:-word}`: **Use Default Values**. If parameter is unset or null, the expansion of *word* shall be substituted; otherwise, the value of parameter shall be substituted.(这里使用substituted是因为最后是对表达式的求值)
* `${parameter:=word}`: **Assign Default Values**. If parameter is unset or null, the expansion of *word* shall be assigned to parameter. In all cases, the final value of parameter shall be substituted. Only *variables*, not positional parameters or special parameters, can be assigned in this way.
* `${parameter:?[word]}`: **Indicate(提示) Error if Null or Unset**. If parameter is unset or null, the expansion of *word* (or a message indicating it is unset if *word* is omitted) shall be written to standard error and the shell exits with a non-zero exit status. Otherwise, the value of parameter shall be substituted. An interactive shell need not exit.
* `${parameter:+word}`: **Use Alternative Value**. If parameter is unset or null, *null* shall be substituted; otherwise, the expansion of *word* shall be substituted.

|  | parameter | parameter | parameter |
| ------ | ------ | ------ | ------ |
|  | Set and Not Null | Set But Null | Unset |
| ${parameter:-word} | substitute parameter | substitute word | substitute word |
| ${parameter-word} | substitute parameter | substitute null | substitute word |
| ${parameter:=word} | substitute parameter | assign word | assign word |
| ${parameter=word} | substitute parameter | substitute null | assign word |
| ${parameter:?word} | substitute parameter | error, exit | error, exit |
| ${parameter?word} | substitute parameter | substitute null | error, exit |
| ${parameter:+word} | substitute word | substitute null | substitute null |
| ${parameter+word} | substitute word | substitute word | substitute null |

In all cases shown with "substitute", the expression is replaced with the value shown. In all cases shown with "assign", parameter is assigned that value, which also replaces the expression.

### 函数

```sh
# 没有参数的函数
demoFun() {
    echo "这是我的第一个 shell 函数!"
}
# 调用使用 `demoFun`

# 有返回值 和cli交互的 函数
funWithReturn(){
    echo "这个函数会对输入的两个数字进行相加运算..."
    echo "输入第一个数字: "
    read aNum
    echo "输入第二个数字: "
    read anotherNum
    echo "两个数字分别为 $aNum 和 $anotherNum !"
    return $(($aNum+$anotherNum))
}
# 调用使用 funWithParam
# 1
# 2
# return 3

# 有参数的函数
funWithParam(){
    echo "第一个参数为 $1 !"
    echo "第二个参数为 $2 !"
    echo "第十个参数为 $10 !"
    echo "第十个参数为 ${10} !"
    echo "第十一个参数为 ${11} !"
    echo "参数总数有 $# 个!"
    echo "作为一个字符串输出所有参数 $* !"
}
funWithParam 1 2 3 4 5 6 7 8 9 34 73
```

### 端口相关

* 查看机器全部开放端口

```sh
# 查看全部开放端口
nmap <ip>
# 查看某个端口的状态
nmap <ip> -p <port>
```

### 操作符相关

shell中的 `&&` `||` `[]` `{}` `()`

* `&&`: `command1 && command2` `&&`左边的命令（命令1）返回真(即返回0，成功被执行）后，&&右边的命令（命令2）才能够被执行；换句话说，"如果这个命令执行成功&&那么执行这个命令"，其语法格式如下 `command1 && command2 && command3 ...`

* `||`: `command1 && command2` `||`则与&&相反。如果||左边的命令（command1）未执行成功，那么就执行||右边的命令（command2）；或者换句话说，"如果这个命令执行失败了||那么就执行这个命令"

* `()`: `(command1;command2;command3....)` 如果希望把几个命令合在一起作为`整体`执行，shell提供了两种方法。既可以在当前shell也可以在子shell中执行一组命令。一条命令需要独占一个物理行，如果需要将多条命令放在同一行，命令之间使用命令分隔符`;`分隔。执行的效果等同于多个独立的命令单独执行的效果。eg: `ls dir &> /dev/null || (cd /home; ls -lh; echo "success")`

* `{}`: `{ command1;command2;command3… }` 命令将在子shell而不是当前shell中作为一个整体被执行，只有在{}中所有命令的输出作为一个整体被重定向时

### 获取命令行参数

[How do I parse command line arguments in Bash][13]

```sh
# 最简单的方式
while getopts "h?vf:" opt; do
    case "$opt" in
    h|\?)
        show_help
        exit 0
        ;;
    v)  verbose=1
        ;;
    f)  output_file=$OPTARG
        ;;
    esac
done

# 可以自定义的获取数量方式
case $key in
    -e|--extension)
    EXTENSION="$2"
    shift # past argument
    shift # past value
    ;;
    -s|--searchpath)
    SEARCHPATH="$2"
    shift # past argument
    shift # past value
    ;;
    -l|--lib)
    LIBPATH="$2"
    shift # past argument
    shift # past value
    ;;
    --default)
    DEFAULT=YES
    shift # past argument
    ;;
    *)    # unknown option
    POSITIONAL+=("$1") # save it in an array for later
    shift # past argument
    ;;
esac
done
```

### 字符串

### [获得字符串长度](https://stackoverflow.com/a/46592486/7152658)

```sh
# 在本地完成 不依赖于expr
echo ${#Str}  # s='abcd'; echo ${#s}
# 与 echo ${#Str} 等价 且在大部分平台能运行
echo -n $Str | wc -m
# 通过表达式方式完成
expr length $Str
```

### 字符串切割

`{string:position:length}`

```sh
str="abcdefghijklm"
echo "${str:0:5}"
# abcde
```

#### 判断a字符串是不是b字符串的子串

```sh
# 最简单写法,但是不一定判断成功
string='My long string'
if [[ $string = *"My long"* ]]; then
  echo "It's there!"
fi

# 比较法杂的写法,但是可以保证在各个平台中运行
string='echo "My string"'
for reqsubstr in 'o "M' 'alt' 'str';do
  if [ -z "${string##*$reqsubstr*}" ] ;then
      echo "String '$string' contain substring: '$reqsubstr'."
    else
      echo "String '$string' don't contain substring: '$reqsubstr'."
    fi
  done
```

### 列表

```sh
# 最简单的列表
for i in 1 2 3; do
    echo "$i"
done
# 变量方式
listVar="1 2 3"
for i in $listVar; do
    echo "$i"
done
```

## 文件相关

### 路径相关

```sh
# 获取文件的父目录
dir=/home/smith/Desktop/Test
parentdir="$(dirname "$dir")"
```

### 命令行写入文件

```sh
# 覆盖以后文件内容
echo "cover exists content" > /path/to/file
# 追加到文件后面
echo "cover exists content" >> /path/to/file

# 可能需要写入的文件或文件夹不存在
mkdir -p /path/to/file/
touch /path/to/file/file_name
echo "cover exists content" > /path/to/file/file_name
```

### 判断文件夹是否存在

```sh
# To check if a directory exists in a shell script you can use the following:
if [ -d "$DIRECTORY" ]; then
  # Control will enter here if $DIRECTORY exists.
fi

# Or to check if a directory doesn't exist:
if [ ! -d "$DIRECTORY" ]; then
  # Control will enter here if $DIRECTORY doesn't exist.
fi
```

### 判断文件是否存在

```sh
if [ -f "$file" ]; then
  # Control will enter here if $file exists.
else
  # Control will enter here if $file doesn't exist.
fi
```

### 跟踪日志文件

```sh
# 查看文件倒数 100 行
tail -100 fileName.log
# 实时监听文件写入
tail -f file_name.log
# 查看文件的倒数 100 行 并实时监听
tail -100f fileName.log
```

### 字符串变量写入文件

将命令行的变量输入到文件中 echo $var > path/to/file 如果变量是string且有换行，`echo "$var" > path/to/file`。如果有权限的问题，不能执行文件夹里面的文件，可以先新建一个文件夹再创建文件并执行

```sh
test="this
is a
test file
"

workdir=/home/ubunt/conf
if [ ! -d $workdir ]; then
mkdir $workdir
touch $workdir/test.tmp
fi

echo "test" > $workdir/test.tmp
```

### 查看文件目录树

```sh
tree         # 基本文件目录树
tree --help  # 显示tree命令的帮助文档
tree -d      # 只显示文件夹的文件目录树
tree -L 3    # 只显示深度为3的文件目录树
```

### 查看文件行数

查看指定文件夹下指定文件的行数[how to count all the lines of code in a directory recursively][11]

```sh
find ./ -name '*.py' | xargs wc -l
```

## 管道

* 匹配符合内容的项目

```sh
ls -a | grep <pattern>
```

* 文件夹特定文件是否有符合的模式

```sh
# 查看指定文件的内容是否符合
cat <file_name> | grep <pattern>
# 查看一类文件的内容是否符合
ls | grep <pattern_filename> | xargs cat | grep <pattern>
```

* 将上一个命令的结果作为参数放在下一个命令`| xargs`

```sh
# 默认会跟在后一个命令的后面 如这里的`cat`命令
ls | xargs cat

# 如果想要在多个地方使用上一结果作为参数 `-I %` eg:git 删除本地和远程的tag
git tag --list 'v1.1.*' | xrags -I % echo 'git tag -d %; git push --delete origin %' | sh
# 启动先 echo 为了防止命令出错
```

## 修改相关

* 修改hosts文件

```sh
$ sudo vim /etc/hosts
# after change file, restart networking
$ sudo /etc/init.d/networking restart
```

* 修改开机启动项

按windwos或者ubuntu键，进入**search your computer**，搜索**startup**，add 一个名称是 guake ，位置是 /usr/bin/guake 的应用成簇

* 修改用户密码

```sh
sudo passwd user-name
# enter password and repeat it
```

* ubuntu 快捷方式

参照[ubuntu添加桌面快捷启动方式的方法][4]。Ubuntu下面所有的快捷方式都放在 /usr/share/applications 下面，当你要创建新的快捷方式的时候，只需要在 /usr/share/applications 创建一个快捷方式名.desktop就行。例如pycharm.desktop。

```sh
[Desktop Entry]
Type=Application
Name=Pycharm
GenericName=Pycharm3
Comment=Pycharm3:The Python IDE
Exec="/home/tools/pycharm-2016.1.3/bin/pycharm.sh" %f
Icon=/home/tools/pycharm-2016.1.3/bin/pycharm.png
Terminal=pycharm
Categories=Pycharm;
```

安装解压运行的软件时，一般是解压出来，确定运行没有问题了， 再将文件夹移动到 `/opt` 或者 `/usr/local` 目录 `mv download_floder_name /opt/software_name`，然后在创建文件的快捷方式

## 解压压缩

* [What's the difference between .tar.gz and .gz, or .tar.7z and .7z][14]: windows里面归档（多个文件合成一个文件）和压缩是一起的，但是linux里面归档和压缩是分开的，tar只负责归档，gzip只负责压缩，所以要实现归档也压缩，就要先 tar 再 gzip，所以最后的文件是`.tar.gz`
* 压缩比率排名`tar.bz2>tar.gz>zip>tar`,压缩率越高，压缩以及解压的时间也就越长

### tar包

tar是linux中最常用的解压缩命令。`tar`命令可用于处理后缀名为`tar`，`tar.gz`，`tgz`，`tar.Z`，`tar.bz2`的文件.这些包的特点是都是以`tar`归档,但是创建压缩文件的方式不一样

```sh
# tar所有的解压或者压缩带的f参数需要放在最后，因为它指定了压缩包名字，否则会出现解压或压缩失败

# 在当前目录解压tar tar.gz
tar -zxvf [tarball.tar.gz|tarball.tar]
tar -Jxvf <filename>.tar.xz            # 解压tar.xz文件 其他的option和教程一样
# 解压 tar 包 到指定目录
tar -zxvf [tarball.tar.gz|tarball.tar] -C path/to/untar/package
# 解压包中指定的文件
tar -xvf test.tar.gz log/1.log         # 解压 test.tar.gz 文件中的
tar -xvf test.tar.gz log/1.log -C test # 将1.log解压到test目录
# 解压时不覆盖原文件
tar -xkvf test.tar.gz                  # k不覆盖原文件

# 归档tar包，不压缩
# 这种方式不会进行压缩，仅做了归档，因此速度极快，同时占用空间也较大
tar -cvf test.tar test1.log test2.log #归档多个文件
tar -cvf test.tar test/* 　           #归档test目录下所有文件
tar -cvf test.tar *.log 　            #归档所有以.log结尾的文件
# 归档并压缩为tar.gz或tar.bz2
tar -zcvf test.tar.gz file1 file2     #打包，并以gzip压缩
tar -jcvf test.tar.bz2 file1 file2    #打包，并以bzip2压缩
# 打包后删除源文件
tar -zcvf test.tar.gz test.log --remove-files
# 打包除指定目录或文件以外的文件  --exclude选项，支持通配符和正则表达式
tar -zcvf test.tar.gz --exclude=test/*.log test/* #打包test目录下所有文件，排除以.log结尾的文件

# 更新tar中的文件
# 向压缩包中更新文件
tar -tf test.tar --add-file=test      #只针对tar包
# 向tar包中增加文件
tar -rf test.tar testfile             #在test.tar包中增加文件，只针对tar包
# 删除压缩包中的文件
tar --delete -f test.tar test1        #从test.tar中删除test1文件

# 查看压缩包中的文件
tar -tvf test.tar                     #可查看test包中有哪些文件
```

相关的 option:

* `-z, --gzip, --gunzip, --ungzip`: filter the archive through gzip
* `-j, --bzip2`: filter the archive through bzip2
* `-J, --xz`: filter the archive through xz
* `-x, --extract, --get`: extract files from an archive
* `-c, --create`: create a new archive
* `-f`: use archive file or device ARCHIVE, 指定解压缩的文件名
* `-v`: verbosely list files processed, 显示操作过程
* `-C, --directory=DIR`: change to directory DIR
* `-k, --keep-old-files`: don't replace existing files when extracting,treat them as errors
* `-t, --list`: list the contents of an archive
* `-r, --append`: append files to the end of an archive
* `--remove-files`: remove files after adding them to the archive
* `--add-file=FILE`: add given FILE to the archive (useful if its name starts with a dash)
* `--delete`: delete from the archive (not on mag tapes!)
* `--strip-components=NUMBER`: strip NUMBER leading components from file names on extraction,如果只想要压缩包的文件，可以去掉目录结构,但是一般不常用

### zip/unzip

zip和unzip命令主要用于处理zip包

```sh
# 解压
unzip -l test.zip         # 可以看到压缩包中的文件名，日期等信息
unzip -v test.zip         # 查看更多信息，例如crc校验信息等
# 解压到指定目录
unzip -o test.zip -d dir  # 将test.zip解压到dir目录 并覆盖原来存在的文件
# 解压压缩包中的指定文件
unzip -o test.zip "1.log" -d dir   # 解压包中的1.log文件到dir目录
unzip -o tet.zip "*.log" -d dir    # 解压包中所有的log文件
# 解压jar包
unzip -o java.jar -d dir  # 解压jar包到指定目录

# 压缩文件
zip -r test.zip test/     # 打包test目录下的文件
zip -rj test.zip test/    # 打包test目录下文件，且压缩包不带test目录
# 指定压缩率打包文件
zip -r8 test.zip test/*   # 数值（1-9）越大，压缩率越高，耗时越长

# 向压缩包中增加或更新文件
zip -u test.zip test2     # 向test.zip 包中增加test2文件
# 删除压缩包的特定文件
zip -d test.zip test      # 删除test.zip包中的test文件

# 压缩时加密
zip -r test.zip test1 test -P 66666 # 使用密码66666加密
```

相关的option:

* `-r`: recurse into directories
* `-j`: junk (`don't record`) directory names
* `-o`: overwrite files WITHOUT prompting

### gzip

```sh
# 解压
gzip -dv test.gz
ungzip < zipfile.gz > outputfile  # 更加通用的方法 Pass the file to gunzip as stdin
# Use zcat (or, on older systems, gzcat)
zcat file.gz > file

# 压缩 gzip对文本的压缩率约有60%~70%
gzip -k ./*          # 当前目录下所有文件进行压缩，每个文件一个gz包
gzip -rkv ./*        # 递归压缩
```

相关options:

* `-k, --keep`: keep (don't delete) input files, after version 1.6
* `-d, --decompress`: decompress
* `-r, --recursive`: operate recursively on directories
* `-v, --verbose`: verbose mode

### rar 包

```sh
# 解压 rar 包
unrar e file_name.rar   # 直接解压文件到当前文件夹
unrar x file_name.rar   # 解压文件夹保持原本的目录结构
unrar x file_name.rar /path/to/extract  # 保持原本的目录结构并解压到/path/to/extract目录
```

相关的option:

* `e`: Extract files without archived paths
* `x`: Extract files with full path
* `v[t[a],b]`: Verbosely list archive contents [technical[all],bare]
* `p`: Print file to stdout

## 远程

```sh
# 远程到默认的 22 端口
ssh user@ip   #  ssh root@127.0.0.1

# 远程到非默认端口
ssh user@ip -p port    # ssh root@127.0.0.1 -p 23
```

* [SCP without password prompt using different username][8]
* [3 Steps to Perform SSH Login Without Password Using ssh-keygen & ssh-copy-id][9]

  ```sh
  ssh-keygen -t rsa -b 2048 -C "your.email@example.com"
  # 最好使用-i指定 rsa 的 public 文件,这样可以避免出错
  ssh-copy-id -i ~/.ssh/id_rsa.pub user@ip -p <port>
  ssh user@ip -p <port>
  # remote ssh run command without password
  ssh user@ip -p <port> "command to run in dest host"
  # remote scp copy file to dest host
  scp -P <port> src_file user@ip:/path/to/dest
  ```

* [Automate ssh-keygen -t rsa so it does not ask for a passphrase][10]：远程不用访问
* 生成多个ssh key的方法:`ssh-keygen -t rsa -f ~/.ssh/id_rsa.domain -C "your@email.com"`就是生成私钥`id_rsa.domain`以及公钥`id_rsa.domain.pub`,其中用`domain`识别组织的不同

## 权限相关

* `chmod -x file/folder`： 去除执行权限
* `chown mail:mail log2012.log`： 改变拥有者和群组
* `chmod 777 -R folder/file`： 给文件夹赋权 -R 递归赋权

## 查看相关

* `du -h --max-depth=1`： 查看文件夹的大小，--max-depth选项是文件树的深度
* `du -h <folder_name>`: 查看文件夹大小
* `tail -f filename.log`： 追踪filename.log日志文件的生成
* 查看内存用量
  * 单独查看内存使用情况的命令：free -m
  * 查看内存及cpu使用情况的命令：top
  * 也可以安装htop工具，这样更直观
    * 安装命令如下： `sudo apt-get install htop`
    * 安装完后，直接输入命令：`htop`
* 查看默认的shell
* 查看消耗
  * 查看内存和SWAP`free`:操作符`-h`更友好的显示使用量如`MB 或 GB`
  * 查看整体消耗情况`top`,按照CPU消耗排序:在界面上`P`,按照内存消耗排序:在界面上`M`

```sh
echo $SHELL
```

* 查看文件夹中最后修改的两个文件(2 last modified file)`ls -lt | head -n 3`

## 进程

* 杀死进程: `kill pid`
* 如果遇到进程kill不死: `kill -9 pid`

## 驱动相关

`mount /etc/cdrom /media/usb`: 挂载磁盘到media/usb目录

## 拷贝相关

`scp local_file remote_username@remote_ip:remote_file`： 文件复制到远程
`scp -r local_folder remote_username@remote_ip:remote_folder`： 文件夹复制到远程

## 时间相关

* 更改时区、时间

  ```sh
  # 时区
  tzselect   # 然后选择 Asia -> China -> beijing time
  # 时间
  cp /usr/share/zoneinfo/Asia/Shanghai /etc/localtime
  ```

* n天之前或者之后

  ```sh
  # 一天或者n天以前
  date -d '-1 day' '+%Y%m%d'

  # 一天或者n天以后
  date -d '+1 day' '+%Y%m%d'
  ```

## 运行相关

* 运行shell脚本只需要 `./script.sh`就行了，但是要有权限`chmod u+x script.sh`

## 系统相关

* 启动系统相关命令

```sh
# 重启
sudo reboot
# 关机
sudo shutdown now
```

## 安装相关

### 安装tar.gz程序

* 解压文件: `tar -zxvf filename.tar.gz`或者到指定的目录中`tar -zxvf filename.tar.gz -C /path/to/folder`
* 进入目录执行配置命令: `./configure`或者指定安装路径`./configure --prefix=/path/to`
* 进行软件编译: `make`
* 完成安装: `make install`
* 清除安装临时文件: `make clean`

### 安装AppImage文件

关于AppImage文件
> AppImages can be downloaded and run without installation or the need for root rights.

```sh
# Making it executable
chmod a+x exampleName.AppImage
# Executing it
./exampleName.AppImage
```

### 安装deb软件包

* 双击运行
* `sudo dpkg -i package-name.deb`

### 卸载软件

* 如果是从Ubuntu Software Center安装的，进入center，找到那个软件，很明显会有`remove`的按钮
* 如果是**tar**、**gz**、**zip**之类解压就能用，免安装的，直接删除
* 如果是自己下载的deb包安装，或者通过`apt-get install`安装、或者通过添加ppa安装，使用`sudo apt-get autoremove software-name`来卸载，为了一次卸干净，可以再加上一个参数`sudo apt-get autoremove --purge software-name`
* 如果是通过configure然后`make & make install`，也可以直接删除；

* `apt install` 或者 `apt update` 提示No space left on device,`df -h`查看机器容量时发现`/boot`盘满了,可以自动卸载`sudo apt autoremove`让软件管理器自动卸载过期的程序

* **PPA源相关**: 部分软件是个人的源,安装的时候要增加ppa源`sudo add-apt-repository ppa:<ppa-repository>`,然后运行`sudo apt-get update; sudo apt-get install <soft>`就能安装相应的软件了.添加的第三方PPA源的位置在`/etc/apt/sources.list.d/*`,内置的源的位置在`/etc/apt/sources.list`, 如果想要卸载第三方的源,运行`sudo add-apt-repository --remove ppa:<ppa-repository>`,然后在`/etc/apt/sources.list.d/*`目录中删除相应的list和save

## 快捷键

`长按 super`: 打开启动器 显示快捷键

`super + [1-9]数字`: 快速启动状态栏上指定位置的应用

`ctrl + super + D`: 最小化所有窗口
`ctrl + super + up`: 最大化窗口
`ctrl + super + down`: 最小化窗口

`alt + F4`: 关闭当前窗口

`alt + tab`： 切换不用应用
`alt + ``： 同一应用（多开）切换另一个独立窗口
`alt + tab`： 同一应用（单开）切换另一个窗口
``

## 错误处理

* [搜狗输入法中文候选项出现乱码][1] [彻底解决ubuntu下sogou输入法无法输出中文或不显示][2]

```sh
# 方法一 重启搜狗输入法
killall fcitx
killall sogou-qimpanel

# 方法二 修复安装依赖 看是否缺失
sudo apt-get install -f

# 方法三 删除配置文件 重启搜狗 关闭输入法进程
cd ~/.config
rm -rf SogouPY/ SogouPY.users/ sogou-qimpanel/
# 最后销重新登录
```

* 开启了 22 端口，但是 ssh 一直失败

```sh
# ufw 已经看到 22 端口开了
sudo ufw status
# 检查本机的所有端口 发现22 端口没有开启
sudo nmap 127.0.0.1
```

在[why cant i allow access to port 22][5]发现要安装 openssh-server，原来ubuntu默认只是装了ssh 客户端，没有默认安装服务端

* shadowsocks-qt5 failed to connect server

在新装了一台ubuntu，使用的是 shadowsocks-qt5 本来ss客户端是能链接上google的，但是安装完了软件之后就发现不能连接了。我在自己的手机和windows都能上网，用windows机器google了一下，发现了[有人遇到相同的问题][3]，于是看了下端口`netstat -nlp | grep 1080`，发现应该是迅雷占用了1080端口，于是将ss客户端端口进行修改，就能正常的科学上网了

## 图形化操作相关

* 文件夹显示的方式

`ctrl + F1` 采用list方式显示文件， `ctrl + F2` 采用 icons方式显示文件，也可以用过`view -> list or icons`进行切换

* 显示隐藏文件

`ctrl + H`切换是否显示隐藏文件，或者通过`view -> show hidden files`进行过切换

## 计算信息摘要

* `MD5`: `md5sum file_name`
* `SHA1`: `sha15sum file_name`

## 设置命令行工具

* 为了防止`rm`带来的悲剧
  * 模拟一个回收站

  ```sh
  # 家目录创建一个回收站文件夹
  mkdir ~/.trash

  # 创建一个 remove.sh 脚本
  vim ~/tool/remove.sh
  # 定义 .trash 文件夹
  TRASH_DIR="/home/user/.trash"
  for i in $*; do
    # 定义秒的时间戳
    STAMP=`date+%s`
    # 得到文件夹名称
    fileName=`basename $i`
    # 移动到 ~/.tarsh 文件夹
    mv $i $TRASH_DIR/$fileName.$STAMP
    # 创建一个提醒
    echo "run remove.sh move $i to $TRASH_DIR/$fileName.$STAMP"
  done

  # 修改 .bashrc 增加一行 设置一个 rm 同名的 alias
  vim ~/.bashrc
  alias rm="sh /home/user/tool/remove.sh"

  # 设置定时任务定时删除自定义的回收站 crontab
  0 0 * * 0 rm -rf /home/user/.trash/*

  # 改进的地方 {设置回收站的最大容量,当单个文件夹大于回收站的最大容量后直接删除文件.当到了文件积累到最大容量后删除最久的文件}
  ```

  * 鸟哥私房菜给 rm 起一个别名

## 制作u盘启动盘

```sh
# 查看u盘挂载在哪里
sudo fdisk -l
# 运行写入命令
sudo dd if=/path/to/iso of=/path/to/dev
```

## shell基本命令相关

### [How do I run .sh files][12]

```sh
chmod +x /path/to/yourscript.sh
/path/to/yourscript.sh
# 如果你的脚本在当前目录
./yourscript.sh
```

### curl

* curl的部分参数:
  * `-i`: 显示全部信息
  * `-l`: 只显示头部信息
  * `-v`: 显示get请求全过程解析
* curl模拟get请求: `curl -XGET 127.0.0.1/api`
* curl模拟post请求
  * 接收键值对参数: `curl -XPOST 127.0.0.1/api -d "param1=value1&param2=value2"`
  * 接收json格式参数: `curl -XPOST 127.0.0.1/api -H "Content-type: application/json" -d '{"param1":"value1","param2": "value2"}'`

### ls

列出当前目录下的文件及文件夹`ls`,列出指定目录的文件或文件夹`ls /path/to/folder`

常用选项:

* `-l`: 以长格式显示列出文件或文件夹的详细信息
* `-S`: 按照文件由小到大排序,默认是降序排列,如果想要升序用`-rS`
* `-h`: 将文件或文件夹的大小转换成更加易读的格式,如 K M G
* `-t`: sort by modification time,newest first

### head

查看文件前面部分

* `head <file_name>`: 查看 file_name 文件的前面部分,默认是10行
* `head -n15 <file_name>`: 指定查看 file_name 的前15行
* `head <file_name_1> <file_name_2>`: 查看 file_name_1 file_name_2 两个文件的前10行,其中文件的分类用`==> file_name <==`
* `head -c15 <file_name>`: 查看 file_name 前15个字符,可以直接用k做单位, `head -c 5k <file_name>`
* `ls | head`: 结合ls查看前面的对象,默认查看前10个, 可以结合ls的命令做出更加多元化的变化`ls -lht | head`查看最近的10个文件

### tail

查看文件的结尾部分

```sh
# 查看文件倒数 100 行
tail -100 fileName.log
# 实时监听文件写入
tail -f file_name.log
# 查看文件的倒数 100 行 并实时监听
tail -100f fileName.log
```

### crontab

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

### grep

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
```

### find

查找内容

* `-name`: 查找名称

* `find . -name '.py'`: 查找文件夹下面所有py结尾的文件
* `find . -name '.py' | xargs wc -l | sort -nr | head -n 30`: 查看文件夹下py文件行数前30行数和相对路径

### sort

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

## Ref

* [Ubuntu离线安装软件包][6]
* [Read values from configuration file and use in shell script][7]
* [SCP without password prompt using different username][8]
* [3 Steps to Perform SSH Login Without Password Using ssh-keygen & ssh-copy-id][9]
* [Automate ssh-keygen -t rsa so it does not ask for a passphrase][10]
* [how to count all the lines of code in a directory recursively][11]
* [How do I run .sh files][12]
* [How do I parse command line arguments in Bash][13]
* [Parameter Expansion][15]

[1]: http://blog.csdn.net/mvpboss1004/article/details/55803557
[2]: http://baijiahao.baidu.com/s?id=1567846043585095&wfr=spider&for=pc
[3]: https://github.com/shadowsocks/shadowsocks-qt5/issues/207
[4]: http://www.jianshu.com/p/0209d5d04216
[5]: https://askubuntu.com/questions/260485/why-cant-i-allow-access-to-port-22-on-ubuntu-12-10
[6]: http://blog.csdn.net/wangqiulin123456/article/details/39582269
[7]: https://stackoverflow.com/questions/18789907/read-values-from-configuration-file-and-use-in-shell-script
[8]: https://unix.stackexchange.com/a/182488
[9]: https://www.thegeekstuff.com/2008/11/3-steps-to-perform-ssh-login-without-password-using-ssh-keygen-ssh-copy-id
[10]: https://stackoverflow.com/a/14946700/7152658
[11]: https://stackoverflow.com/a/1358573/7152658
[12]: https://askubuntu.com/a/38670
[13]: https://stackoverflow.com/a/14203146/7152658
[14]: https://askubuntu.com/questions/122141/whats-the-difference-between-tar-gz-and-gz-or-tar-7z-and-7z
[15]: http://pubs.opengroup.org/onlinepubs/009695399/utilities/xcu_chap02.html#tag_02_06_02