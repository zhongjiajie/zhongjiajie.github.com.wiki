## git 相关
change git default editor: git config --global core.editor vim
make git know chinese: git config --global core.quotepath false
[git 每次提醒要输入用户名和密码](https://stackoverflow.com/questions/6565357/git-push-requires-username-and-password)
[git warning push default is unset its implicit value is changing](https://stackoverflow.com/questions/19720711/git-warning-push-default-is-unset-its-implicit-value-is-changing)

## docker

* docker 删除虚悬镜像 `docker rmi $(docker ps -f dangling=true)`
* [docker-compose v2 + external container](https://stackoverflow.com/questions/39067295/docker-compose-external-container)
* 用 docker-compose 部署的时候如果要先build一些东西的话，可以直接在 service 下面放一个 `build` 任务，部署的时候用 `docker-compose up --build` 如果没有 `--build` 的话就会引用已经存在的镜像，没有更新到
* docker 显示容器的IP `docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' container_name_or_id` 参见[how to get a docker containers ip address from the host](https://stackoverflow.com/questions/17157721/how-to-get-a-docker-containers-ip-address-from-the-host)
* 查看 docker 指定 network 上面有的容器 `docker network inspect network_name -f "{{range .Containers}}{{.Name}} {{end}}"` 主要参照了[how to get a docker containers ip address from the host](https://stackoverflow.com/questions/17157721/how-to-get-a-docker-containers-ip-address-from-the-host)的写法

## 网站推荐

应用切换对比网站: [AlternativeTo][https://alternativeto.net/]

## Python
Simple http server

```shell
# python 2
python2 -m SimpleHTTPSerer
# python 3
python3 -m http.server
```

## mysql

* insert 多条记录 `insert into table_name values (1),(2),(3),(4),(5);`
* 使用mysqldump时报错 Warning: World-writable config file '/etc/mysql/my.cnf' is ignored，是使用 docker-compose 运行 mysql 的，在[这里](https://ubuntuforums.org/showthread.php?t=1811158)看到是配置文件的权限不对，对外部卷的配置文件进行修改 `sudo chmod 0644 /etc/mysql/my.cnf`,重启 mysql 后正常运行

## linux

* [What's the difference between .tar.gz and .gz, or .tar.7z and .7z](https://askubuntu.com/questions/122141/whats-the-difference-between-tar-gz-and-gz-or-tar-7z-and-7z): windows里面归档（多个文件合成一个文件）和压缩是一起的，但是linux里面归档和压缩是分开的，tar只负责归档，gzip只负责压缩，所以要实现归档也压缩，就要先 tar 再 gzip，所以最后的文件是`.tar.gz`
* [Linux工具快速教程](http://linuxtools-rst.readthedocs.io/zh_CN/latest/index.html)
  * 重启 cron 服务 `service cron restart`

## github相关链接

### How to write in github

- [github - Basic writing and formatting syntax](https://help.github.com/articles/basic-writing-and-formatting-syntax/): 基本的github markdown 语法
- [github - Working with advanced formatting](https://help.github.com/articles/working-with-advanced-formatting/): 进阶写法：表格、网址、代码的编写
  - [github - Organizing information with tables](https://help.github.com/articles/organizing-information-with-tables/): 包括了制作表格，表格中格式化，内容的对齐
  - [github - Autolinked references and URLs](https://help.github.com/articles/autolinked-references-and-urls/): 基本的网址链接，github ISSUE 和 PR 的链接
  - [github - Creating and highlighting code blocks](https://help.github.com/articles/creating-and-highlighting-code-blocks/): 基本的代码写法和有高亮的代码写法
- [github - EMOJI CHEAT SHEET](https://www.webpagefx.com/tools/emoji-cheat-sheet/): github 中使用 emoji 表情
- [github help wiki](https://help.github.com/categories/wiki/): 关于 github wiki 的写法
  - [github - Adding wiki pages via the online interface](https://help.github.com/articles/adding-wiki-pages-via-the-online-interface/): 怎么创建新的 wiki page
  - [github - Adding and editing wiki pages locally](https://help.github.com/articles/adding-and-editing-wiki-pages-locally/): 怎么在本地编辑 wiki
  - [github - Adding images to wikis](https://help.github.com/articles/adding-images-to-wikis/):
  - [github - Adding links to wikis](https://help.github.com/articles/adding-links-to-wikis/):
  - [personal gist - github-wiki-how-to](https://gist.github.com/subfuzion/0d3f19c4f780a7d75ba2): 介绍作者怎么应用 wiki
  - [good wiki example - Boostnote](https://github.com/BoostIO/Boostnote/wiki): Boostnote 通过自定义 sidebar 完成了 wiki 的树形结构目录

## shell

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

* 备份 docker 中的 mysql 数据

```shell
#!/usr/shell
backupDir=/srv/mysql/backupDir
backupDate=$(date +%Y%m%d)
backupKeepday=30

if [ ! -d $backupDir ]; then
  mkdir $backupDir
fi

find $backupDir/*.gz -ctime +$backupKeepday -delete

docker exec mysql \
sh -c 'exec mysqldump test -uroot -p"$MYSQL_ROOT_PASSWORD"' \
| gzip -c > $backupDir/$backupDate.gz
```

* [Read values from configuration file and use in shell script](https://stackoverflow.com/questions/18789907/read-values-from-configuration-file-and-use-in-shell-script)

Read values from configuration file and use in shell script

```shell

```