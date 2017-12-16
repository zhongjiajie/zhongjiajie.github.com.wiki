# ubuntu常用操作和命令汇总

## 修改配置相关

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

## 安装程序相关

* 安装AppImage文件

关于AppImage文件
> AppImages can be downloaded and run without installation or the need for root rights.

```shell
# Making it executable
chmod a+x exampleName.AppImage
# Executing it
./exampleName.AppImage
```

* 安装deb软件包
  * 双击运行
  * `sudo dpkg -i package-name.deb`

## 快捷键

`长按 super`: 打开启动器 显示快捷键

`super + [1-9]数字`: 快速启动状态栏上指定位置的应用

`ctrl + super + D`: 最小化所有窗口
`ctrl + super + up`: 最大化窗口
`ctrl + super + down`: 最小化窗口

`alt + F4`: 关闭当前窗口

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

## shadowsocks-qt5 failed to connect server

在新装了一台ubuntu，使用的是 shadowsocks-qt5 本来ss客户端是能链接上google的，但是安装完了软件之后就发现不能连接了。我在自己的手机和windows都能上网，用windows机器google了一下，发现了[有人遇到相同的问题][3]，于是看了下端口`netstat -nlp | grep 1080`，发现应该是迅雷占用了1080端口，于是将ss客户端端口进行修改，就能正常的科学上网了

## 图形化操作相关

* 文件夹显示的方式

`ctrl + F1` 采用list方式显示文件， `ctrl + F2` 采用 icons方式显示文件，也可以用过`view -> list or icons`进行切换

* 显示隐藏文件

`ctrl + H`切换是否显示隐藏文件，或者通过`view -> show hidden files`进行过切换

## Ref
[1]: http://blog.csdn.net/mvpboss1004/article/details/55803557
[2]: http://baijiahao.baidu.com/s?id=1567846043585095&wfr=spider&for=pc
[3]: https://github.com/shadowsocks/shadowsocks-qt5/issues/207
[4]: http://www.jianshu.com/p/0209d5d04216
[5]: https://askubuntu.com/questions/260485/why-cant-i-allow-access-to-port-22-on-ubuntu-12-10