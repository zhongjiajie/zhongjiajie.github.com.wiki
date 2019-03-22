# 疑难排错

## 空间不足

* [Centos新添加硬盘LVM扩容][3]:
* 通过命令链接在后台运行的进程[1]: `jobs`看看有什么进程，`fg %进程号`接入进程，**ps：要在同一个terminal里面**

## 网络

* 开启了服务后，用`nmap`查看对口开启，本地能`telnet`通，远端不能`telnet`端口号，显示**no route to host**： [局域网no route to host 解决][4]

## Ref

* [How to suspend and bring a background process to foreground][1]
* [局域网no route to host 解决][4]

[1]: https://unix.stackexchange.com/a/45029
[3]: http://www.zhangmin.tech/add-new-disk-by-lvm.html
[4]: http://blog.51cto.com/2614223/764757