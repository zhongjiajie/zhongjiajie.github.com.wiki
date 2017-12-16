# shell 命令汇总

## 文件相关

* 命令行写入文件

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

* 判断文件夹是否存在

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

* 判断文件是否存在

```shell
if [ -f "$file" ]; then
  # Control will enter here if $file exists.
else
  # Control will enter here if $file doesn't exist.
fi
```

* 跟踪日志文件

```shell
tail -f file_name.log
```

* [Read values from configuration file and use in shell script](https://stackoverflow.com/questions/18789907/read-values-from-configuration-file-and-use-in-shell-script)

## 系统相关

* 启动系统相关命令

```shell
# 重启
sudo reboot
# 关机
sudo shutdown now
```

* 查看默认的shell

```shell
echo $SHELL
```

## 解压

* 解压tar包

```shell
tar -zxvf tarball.tar path/to/untar/package
```

## 远程

```shell
# 远程到默认的 22 端口
ssh user@ip   #  ssh root@127.0.0.1

# 远程到非默认端口
ssh user@ip -p port    # ssh root@127.0.0.1 -p 23
```