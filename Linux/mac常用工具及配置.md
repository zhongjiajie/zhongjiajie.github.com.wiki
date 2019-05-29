# mac常用工具及配置

## 鼠须管输入法

鼠须管输入法是RIME输入法的mac名称,可以直接去官网进行安装.

* 使用`contol + \``调出配置菜单配置,可以配置简体繁体,半角全角

## homebrew

### 国内镜像

* [清华大学homebrew镜像][1]
* [中科大homebrew镜像][2]

## docker

* **安装**: [官网下载][3]dmg安装包,然后安装即可.
* **配置国内源**: 启动docker后,点击图标,preferences->daemon->registry mirrors增加如下对应内容
  * `http://registry.docker-cn.com`: docker官方国内源,使用HTTP可以避免产生证书问题
  * `http://docker.mirrors.ustc.edu.cn`: dockerhub中科大源
  * [阿里云dockerhub官网][4]中找对应的源链接

## 相关快捷键

* `command + F3`或者`Fn + F11`: 显示桌面

## FAQ

### 文件操作

#### 复制剪切粘贴

* `command + c`: 复制文件到剪贴板
* `command + v`: 粘贴文件,源文件仍保留
* `command + option + v`: 粘贴文件,删除源文件,相当于剪切功能

### 邮件

* `command + 点击`: 多选邮件,可以进行已读或者删除操作
* `command + A`: 选择全部邮件

---

[1]: https://mirrors.tuna.tsinghua.edu.cn/help/homebrew/
[2]: https://lug.ustc.edu.cn/wiki/mirrors/help/brew.git
[3]: https://docs.docker.com/v17.12/docker-for-mac/install/
[4]: https://cr.console.aliyun.com/#/accelerator