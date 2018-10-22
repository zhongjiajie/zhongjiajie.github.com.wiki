# shell命令汇总

## shell基础

### 配置相关

#### 避免`删除` `复制` `移动`命令的误操作

```shell
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'
```

#### source global definitions

```shell
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi
```

#### 设置环境变量

* `PATH=$PATH:/path/to/bin`: 控制台中设置，不赞成这种方式，因为他只对当前的shell 起作用，换一个shell设置就无效了
* 修改`/etc/profile`文件`export PATH="$PATH:/NEW_PATH"`如果你的计算机仅仅作为开发使用时推存使用这种方法，因为所有用户的shell都有权使用这个环境变量，可能会给系统带来安全性问题。这里是针对所有的用户的，所有的shell
* 修改`~/.bashrc`文件`export PATH="$PATH:/NEW_PATH"`:可以把使用这些环境变量的权限控制到用户级别，这里是针对某一特定的用户，如果你需要给某个用户权限使用这些环境变量，你只需要修改其个人用户主目录下的 .bashrc文件就可以了

#### 修改主机名

* centos7: `hostnamectl status`查看主机名相关命令,`sudo hostnamectl --static set-hostname <host-name>`永久修改主机名,不需要重启,注销重新登录就能看到主机名变化了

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

```shell
if [ "$A" = "GS" ]; then
  echo "yes"
elif [ "$A" = "UC" ]; then
  echo "no"
else
  echo  "your are wrong"
fi
```

如果`if`中要有判断条件

```shell
# || &&
if [ "$option" = "Y" ] || [ "$option" = "y" ]; then
    echo "Entered $option"
fi
```

### case

```shell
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

### 函数

```shell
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

```shell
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

```shell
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

#### 判断a字符串是不是b字符串的子串

```shell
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

```shell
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

```shell
# 获取文件的父目录
dir=/home/smith/Desktop/Test
parentdir="$(dirname "$dir")"
```

### 命令行写入文件

```shell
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

```shell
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

```shell
if [ -f "$file" ]; then
  # Control will enter here if $file exists.
else
  # Control will enter here if $file doesn't exist.
fi
```

### 跟踪日志文件

```shell
# 查看文件倒数 100 行
tail -100 fileName.log
# 实时监听文件写入
tail -f file_name.log
# 查看文件的倒数 100 行 并实时监听
tail -100f fileName.log
```

### 字符串变量写入文件

将命令行的变量输入到文件中 echo $var > path/to/file 如果变量是string且有换行，`echo "$var" > path/to/file`。如果有权限的问题，不能执行文件夹里面的文件，可以先新建一个文件夹再创建文件并执行

```shell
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

```shell
tree         # 基本文件目录树
tree --help  # 显示tree命令的帮助文档
tree -d      # 只显示文件夹的文件目录树
tree -L 3    # 只显示深度为3的文件目录树
```

### 查看文件行数

查看指定文件夹下指定文件的行数[how to count all the lines of code in a directory recursively][11]

```shell
find ./ -name '*.py' | xargs wc -l
```

## 管道

* 匹配符合内容的项目

```shell
ls -a | grep <pattern>
```

* 文件夹特定文件是否有符合的模式

```shell
# 查看指定文件的内容是否符合
cat <file_name> | grep <pattern>
# 查看一类文件的内容是否符合
ls | grep <pattern_filename> | xargs cat | grep <pattern>
```

* 将上一个命令的结果作为参数放在下一个命令`| xargs`

```shell
# 默认会跟在后一个命令的后面 如这里的`cat`命令
ls | xargs cat

# 如果想要在多个地方使用上一结果作为参数 `-I %` eg:git 删除本地和远程的tag
git tag --list 'v1.1.*' | xrags -I % echo 'git tag -d %; git push --delete origin %' | sh
# 启动先 echo 为了防止命令出错
```

## 修改相关

* 修改hosts文件

```shell
$ sudo vim /etc/hosts
# after change file, restart networking
$ sudo /etc/init.d/networking restart
```

* 修改开机启动项

按windwos或者ubuntu键，进入**search your computer**，搜索**startup**，add 一个名称是 guake ，位置是 /usr/bin/guake 的应用成簇

* 修改用户密码

```shell
sudo passwd user-name
# enter password and repeat it
```

* ubuntu 快捷方式

参照[ubuntu添加桌面快捷启动方式的方法][4]。Ubuntu下面所有的快捷方式都放在 /usr/share/applications 下面，当你要创建新的快捷方式的时候，只需要在 /usr/share/applications 创建一个快捷方式名.desktop就行。例如pycharm.desktop。

```shell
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

### tar包

```shell
# 解压 tar 包
tar -zxvf tarball.tar path/to/untar/package
```

相关的 option:

* `-x`: 对 tar 命令执行解压操作
* `-f`: 指定解压缩的文件名

#### tar.xz

```shell
tar xvJf <filename>.tar.xz
```

## rar 包

```shell
# 解压 rar 包
unrar e file_name.rar   # 直接解压文件到当前文件夹
unrar x file_name.rar   # 解压文件夹保持原本的目录结构
unrar x file_name.rar /path/to/extract  # 保持原本的目录结构并解压到/path/to/extract目录
```

## 远程

```shell
# 远程到默认的 22 端口
ssh user@ip   #  ssh root@127.0.0.1

# 远程到非默认端口
ssh user@ip -p port    # ssh root@127.0.0.1 -p 23
```

* [SCP without password prompt using different username][8]
* [3 Steps to Perform SSH Login Without Password Using ssh-keygen & ssh-copy-id][9]

  ```shell
  ssh-keygen -t rsa -b 2048 -C "your.email@example.com"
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

```shell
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

  ```shell
  # 时区
  tzselect   # 然后选择 Asia -> China -> beijing time
  # 时间
  cp /usr/share/zoneinfo/Asia/Shanghai /etc/localtime
  ```

* n天之前或者之后

  ```shell
  # 一天或者n天以前
  date -d '-1 day' '+%Y%m%d'

  # 一天或者n天以后
  date -d '+1 day' '+%Y%m%d'
  ```

## 运行相关

* 运行shell脚本只需要 `./script.sh`就行了，但是要有权限`chmod u+x script.sh`

## 系统相关

* 启动系统相关命令

```shell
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

```shell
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

```shell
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

```shell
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

  ```shell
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

```shell
# 查看u盘挂载在哪里
sudo fdisk -l
# 运行写入命令
sudo dd if=/path/to/iso of=/path/to/dev
```

## shell基本命令相关

### [How do I run .sh files][12]

```shell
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

```shell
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

  ```shell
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

```shell
SYNOPSIS
       grep [OPTIONS] PATTERN [FILE...]
       grep [OPTIONS] [-e PATTERN]...  [-f FILE]...  [FILE...]
```

```shell
# 查找文件
grep 'test' jvm.log
# 多文件查找
grep 'test' jvm.log gc.log
# 在指定目录下查找所有符合关键字的文件 -r -n
grep 'test' /home/admin/ -r -n
# grep 中OR 匹配 \| : 注意转义
grep 'pattern1\|pattern2' jvm.log
```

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