# docker

## docker 相关基础

* docker 删除虚悬镜像 `docker rmi $(docker ps -f dangling=true)`
* 用 docker-compose 部署的时候如果要先build一些东西的话，可以直接在 service 下面放一个 `build` 任务，部署的时候用 `docker-compose up --build` 如果没有 `--build` 的话就会引用已经存在的镜像，没有更新到

### 网络相关

* 查看 docker 指定 network 上面有的容器 `docker network inspect network_name -f "{{range .Containers}}{{.Name}} {{end}}"` 主要参照了[how to get a docker containers ip address from the host](https://stackoverflow.com/questions/17157721/how-to-get-a-docker-containers-ip-address-from-the-host)的写法
* [docker-compose v2 + external container](https://stackoverflow.com/questions/39067295/docker-compose-external-container)
* docker 显示容器的IP `docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' container_name_or_id` 参见[how to get a docker containers ip address from the host](https://stackoverflow.com/questions/17157721/how-to-get-a-docker-containers-ip-address-from-the-host)

## docker FAQ

* [Cannot install packages inside docker Ubuntu image][1]: should `apt-get -qq update` first, because no package cache in the image

## ref
[1]: https://stackoverflow.com/questions/27273412/cannot-install-packages-inside-docker-ubuntu-image