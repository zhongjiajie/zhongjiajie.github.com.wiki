# jetbrains ide使用指南

## Pycharm

### 相关设置

* 代码过长 设置换行 `View -> Active Editor -> Use Soft Wraps`

### 相关快捷键

* 打开ide显示的快捷方式
  * search every thing: double `shift`
  * go to file: `ctrl + shift + N`
  * recent file: `ctrl + E`
  * navigation bar: `alt + home`
* 删除一整个单词： `ctrl + del/backspace`向前向后删除一个单词
* 在任意位置换行： `shift + Enter`
* 代码展开/合并： `ctrl +/-`
* 全部代码展开/合并： `ctrl shift +/-`
* 查找工程的内容： `ctrl + shift + f`
* 查找当前内容： `ctrl + f`
* 格式化import： `alt + ctrl + o`
* 格式化代码： `ctrl + shift + l` 会和 ubuntu 的锁屏冲突，一般 `ctrl + alt + shift + l` 也可以
* 替换内容： `ctrl + r`
* 撤销/取消撤销: `ctrl + z / ctrl + shift + z`

### 远程开发、调试代码

[pycharm ssh interpter No such file or directory][1]

### Pycharm FAQ

* 修改`.idea`文件的内容: pycharm默认不显示`.idea`文件,有时候需要手动修改`.idea`文件,比如加了一个错误的单词到了项目的用户字典.可以通过左上角进行切换`Project`切换成`Project Files`

## IntelliJ IDEA

* 新拿到一个项目文件之后,发现java代码不能运行,处理方式如下
  * `file -> Project Structure -> Modules`,如果Modules页无内容可以通过`+`添加项目目录
  * 然后选择包含源代码的目录,点击`Sources`标签将文件夹设置成源代码文件夹,此时文件夹会变成蓝色
  * 此时运行如果报Cannot start compilation: the output path is not specified for module "Test". Specify the out错误,这是因为没有设置项目的output路径,要进行如下修改
    * `file -> Project Structure -> Modules -> Paths`选择Inherit project compile path
    * `file -> Project Structure -> Modules -> Project`在Project compiler output中选择`项目路径+/out`
* 通过右上方运行的 `Application -> edit configuration -> program arguments` 可以自定义运行时的参数
* git控制文件在工程文件夹父目录,想要引用在父目录的git对工程进行管理,`导航栏vcs->enable version control integration`
* 通过idea的`maven project -> install`将项目打包到本地的maven库中,在别的项目中配置好`pom.xml`就可以调用库中的相关依赖,不用手动打包然后放到相关项目的target文件夹中.在sc-jwy项目的dubbo中涉及了将api和service分开来的情况
* 自动生成beans对象的`getter`和`setter``右键 -> Generate -> ConStructor -> 选择全部的的beans明细属性`
* idea提示 **Usage of API documented as @since 1.6+** [Intellij IDEA 出现“Usage of API documented as @since 1.6+”的解决办法][10]
* idea有一个代码质量管理的开源平台,名为 sonar,可以通过idea的插件安装,需要同时安装*SonarLint*和*SonarQube*
* 一个实例打开多个窗口[IntelliJ: Working on multiple projects][19]
* `ctrl + shift + t`->`Create New Test`->`choose member to test`->`chick ok`.或者用`Navigate`->`test`->`Create New Test`

## Ref

* [pycharm ssh interpter No such file or directory][1]

[1]: https://stackoverflow.com/a/34359948/7152658