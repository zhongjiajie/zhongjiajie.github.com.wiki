# docker

## 相关书籍

* [Docker — 从入门到实践][3]： [[Docker从入门到实践]]

## docker 相关基础

### 配置

* [docker-Post-installation steps for Linux][2]
* 镜像加速器
  * [Docker 中国官方镜像加速][4]
  * [Docker官网解释的加速引擎][5]
  * [注册并使用阿里云镜像库][6]

### 基本命令

* [[/img/docker-basic-command.png|docker-basic-command]]
* 进入 docker 容器 `docker exec -it container_name bash`
* docker 删除虚悬镜像 `docker rmi $(docker images -f dangling=true)`
* 删除所有停止/退出镜像 `docker rm $(docker ps -aq -f status=exited)` `-f` 是过滤参数
* docker-compose 运行指定 yml 文件 `docker-compose -f docker-compose-file.yml up -d`
* 用 docker-compose 部署的时候如果要先build一些东西的话，可以直接在 service 下面放一个 `build` 任务，部署的时候用 `docker-compose up --build` 如果没有 `--build` 的话就会引用已经存在的镜像，没有更新到
* docker格式化ps输出 `Docker ps -format 'table {{.ID}}\t{{.Image}}\t{{.Command}}\t{{.CreatedAt}}\t{{.Status}}\t{{.Ports}}\t{{.Names}}'` 这是`docker ps`的原生输出，format后面的`table`是格式化输出成表格

### 网络相关

* 查看容器的网络，参考[how to get a docker containers ip address from the host][7]：
  * modern Docker client syntax: `docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' container_name_or_id`
  * old Docker client syntax: `docker inspect --format '{{ .NetworkSettings.IPAddress }}' container_name_or_id`
* 查看 docker 指定 network 上面有的容器 `docker network inspect network_name -f "{{range .Containers}}{{.Name}} {{end}}"` 主要参照了[how to get a docker containers ip address from the host][7]的写法
* [docker-compose v2 + external container](https://stackoverflow.com/questions/39067295/docker-compose-external-container)
* docker 显示容器的IP `docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' container_name_or_id` 参见[how to get a docker containers ip address from the host](https://stackoverflow.com/questions/17157721/how-to-get-a-docker-containers-ip-address-from-the-host)

## example

* [MySQL Docker Containers: Understanding the basics][8]： 通过一步步部署mysql的例子说明了docker是怎么运行的，链接一个已经存在的container
* [severalnines-dockder+mysql][8]

## docker FAQ

* [Cannot install packages inside docker Ubuntu image][1]: should `apt-get -qq update` first, because no package cache in the image
* docker-mysql用数据卷自定义配置之后connect mysql会变慢，可以在自定义配置文件section **mysqld**增加`skip-name-resolve`选项
* docker-mysql自定义文件编码section **mysql**&**client** default-character-set=utf8 并且 section **mysqld** `character-set-server=utf8`
* [docker Hub Automated Build with specify tag][10]
* rename images or change name `docker tag src_img:latest myname/dest_img:latest` or `docker tag d583c3ac45fd myname/dest_img:latest` and `docker rmi src_img`,参照[Docker how to change repository name or rename image][11]
* docker build如果上一次运行成功,下次再运行会直接使用cache,`docker build --no-cache`可以指定不使用cache,[How to force docker for clean build of an image][12]

## Tips

* 当遇到部分 `Dockerfile` 没有办法没有正确写出来的时候，可以去 github 搜索一下 `base images + pkg_to_install`
* 当遇到本地 `docker build` 过慢时，可以将 Dockerfile 放到 github 上，然后在 docker hub 上设置对应 `automated-build` 当提交到 github master上后就会自动 build

## Ref

* [docker-Post-installation steps for Linux][2]
* [Docker — 从入门到实践][3]
* [Docker 中国官方镜像加速][4]
* [Docker官网解释的加速引擎][5]
* [注册并使用阿里云镜像库][6]
* [how to get a docker containers ip address from the host][7]
* [MySQL Docker Containers: Understanding the basics][8]
* [severalnines-dockder+mysql][8]
* [severalnines-mysql][9]
* [Docker Hub Automated Build - Tagging][10]
* [Docker how to change repository name or rename image][11]
* [How to force docker for clean build of an image][12]

[1]: https://stackoverflow.com/questions/27273412/cannot-install-packages-inside-docker-ubuntu-image
[2]: https://docs.docker.com/engine/installation/linux/linux-postinstall/
[3]: https://www.gitbook.com/book/yeasy/docker_practice/details
[4]: https://www.docker-cn.com/registry-mirror
[5]: https://docs.docker.com/registry/recipes/mirror/#use-case-the-china-registry-mirror
[6]: https://yeasy.gitbooks.io/docker_practice/content/install/mirror.html
[7]: https://stackoverflow.com/a/20686101/7152658
[8]: https://severalnines.com/blog/mysql-docker-containers-understanding-basics
[9]: https://severalnines.com/blog?series=745&keywords=mysql
[10]: https://stackoverflow.com/questions/25328166/docker-hub-automated-build-tagging
[11]: https://stackoverflow.com/a/25214186/7152658
[12]: https://stackoverflow.com/questions/35594987/how-to-force-docker-for-clean-build-of-an-image