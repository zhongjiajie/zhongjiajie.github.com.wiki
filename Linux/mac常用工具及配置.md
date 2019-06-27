# mac常用工具及配置

## 必要配置相关

* 默认显示全部文件: 命令行中运行`defaults write com.apple.finder AppleShowAllFiles YES`
* 设置标准功能键: 让function键是F1..F12,`苹果标志->System Preferences->keyboard->Use F1 F2 as standard functions key`
* 设置触摸板为单击: `苹果标志->System Preferences->Trackpad->Tap to click`
* 配置Dock相关: `苹果标志->System Preferences->Dock`
  * 调整合适大小: `size`
  * 关闭移动放大: `Magnification`
  * 摆放位置: `Position on screen`
* 全键盘控制模式: 用于弹窗时使用键盘切换选项`System Preferences->Keyboard->Shortcuts->All controls`
* 配置hot Corners: 鼠标移动屏幕四个角落时能触发指定效果`System Preferences->Desktop & Screen Saver->Screen Saver->Hot Corners`
* 调整屏幕分辨率: `System Preferences->Displays->Display->Scaled`

## 相关快捷键

[mac官方快捷键指南][5]

* 显示桌面: `command + F3`或者`Fn + F11`
* 进行截屏: `command + shift + 5`
* 显示或者隐藏隐藏文件: `command + shift + .`
* 调节键盘背光情况: `fn + F5/F6`
* finder中返回上一层目录: `command+方向上键` 进入下一层目录: `command+方向下键`

### chrome快捷键

* `command + Y`: 查看历史记录
* `command + R`: reload页面
* `command + alt + I`: 打开调试页面

## 常用软件

### 鼠须管输入法

官网下载,鼠须管输入法是RIME输入法的mac名称,可以直接去官网进行安装.

* 配置简体繁体,半角全角: `contol + \``
* 部署配置: `option + control + \``

#### rime配置相关

[官网配色推荐][7]

```yaml
style:
  border_height: 0
  border_width: 0
  color_scheme: ink
  corner_radius: 10
  font_face: "Lucida Grande"
  font_point: 13
  horizontal: false
  inline_preedit: true
  label_font_point: 13
  line_spacing: 5
  spacing: 10
```

### Homebrew

原生的homebrew是终端下的命令管理,专门用于安装终端下的软件,直接运行`brew install <shell-package>`就行.

* 安装: `/usr/bin/ruby -e "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/master/install)"`
* 搜索: `brew search <package>`
* 安装: `brew install <package>`
* 查看安装软件的信息: `brew info <package>`查看软件的信息,例如怎么配置的(autojump的配置信息就在里面)

#### 国内镜像

* [清华大学homebrew镜像][1]
* [中科大homebrew镜像][2]

#### Homebrew Cask

Homebrew Cask就是这样一款终端下的程序管理器，它扩展了Homebrew，方便你快速维护日常软件的安装升级和卸载，复制如下命令在终端下运行，按回车后等待安装成功

* 安装: `brew install caskroom/cask/brew-cask`
* 搜索: `brew cask search <package>`
* 安装: `brew cask install <package>`

### docker

* **安装**: [官网下载][3]dmg安装包,然后安装即可.
* **配置国内源**: 启动docker后,点击图标,preferences->daemon->registry mirrors增加如下对应内容
  * `http://registry.docker-cn.com`: docker官方国内源,使用HTTP可以避免产生证书问题
  * `http://docker.mirrors.ustc.edu.cn`: dockerhub中科大源
  * [阿里云dockerhub官网][4]中找对应的源链接

### Dash

Dash是一个API文档浏览器,以及代码片段管理工具,查API文档操作可能是写代码人每日都要做的动作

将Das绑定了`shift+space`快捷键之后就能在ide中直接使用快捷键调用Dash进行文档的查询

### 数据库相关

#### mysql-client

[参考][8]

* 安装`brew install mysql-client`
* 检查`ls /usr/local/opt/mysql-client/bin`
* 配置到环境变量`.zshrc`或者`.bashrc` `export PATH="/usr/local/opt/mysql-client/bin:$PATH"`

### 命令行相关

#### zsh

#### oh-my-zsh

更好配置zsh的工具,需要安装的插件是:

* git: 自带并默认配置
* autojump: 自动跳转文件目录(使用`brew info autojump`查看怎么配置对应的zsh)

#### ITerm2

更好的命令行客户端

相关配置:

* 配置显示title:
  * `Preferences -> Profiles -> Terminal, uncheck "Allow terminal to report window title"`
  * `Preferences -> Appearance -> Window & Tab Titles: tick 'Show profile name'`

相关快捷键:

* 新建tab: `command + t`
* 切换tab: `command + <对应的number>`
* 重命名tab: `command + i`

### SizeUp

窗口管理软件,将整个屏幕切成对应的窗口

* `control+option+command + M`: 使当前窗口全屏
* `control+option+command + 方向键上键`: 使当前窗口占用当前屏幕上半部分
* `control+option+command + 方向键下键`: 使当前窗口占用当前屏幕下半部分
* `control+option+command + 方向键左键`: 使当前窗口占用当前屏幕左半部分
* `control+option+command + 方向键右键`: 使当前窗口占用当前屏幕右半部分
* `control+option + 方向键左键`: 将当前窗口发送到左边显示器屏幕
* `control+option + 方向键右键`: 将当前窗口发送到右边显示器屏幕

### Fliqlo

时间屏保,官网下载

* 如果想要不显示小的时间可以将屏保中的**show with clock**去掉

## FAQ

### 文件操作

#### 复制剪切粘贴

* `command + c`: 复制文件到剪贴板
* `command + v`: 粘贴文件,源文件仍保留
* `command + option + v`: 粘贴文件,删除源文件,相当于剪切功能

#### 退出编辑时选择不保存或者取消

[相关][6]

* 根据[必要配置相关](#必要配置相关)设置全键盘控制
* `command + w`显示退出选项
* `Tab`切换选项
* `spaceBar`确定选项

### 邮件

* `command + 点击`: 多选邮件,可以进行已读或者删除操作
* `command + A`: 选择全部邮件

### 查看今天所在的周

`ncal -w`

### 修改文件的默认打开方式

`选中文件 -> command+i -> open with -> 选择对应的app -> change all`

### 格式化u盘

点击`磁盘工具 -> 选中要格式化的磁盘 -> 抹掉`,或者英文版`Disk utility -> 选择要格式化的磁盘 -> Erse`

### 设置默认浏览器

`System Preferences -> general -> default web browser`

---

[1]: https://mirrors.tuna.tsinghua.edu.cn/help/homebrew/
[2]: https://lug.ustc.edu.cn/wiki/mirrors/help/brew.git
[3]: https://docs.docker.com/v17.12/docker-for-mac/install/
[4]: https://cr.console.aliyun.com/#/accelerator
[5]: https://support.apple.com/zh-cn/HT201236
[6]: https://superuser.com/a/1160589
[7]: https://www.v2ex.com/t/413553
[8]: https://stackoverflow.com/a/55692783/7152658
