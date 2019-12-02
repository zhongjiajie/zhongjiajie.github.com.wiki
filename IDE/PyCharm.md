# PyCharm

## 相关设置

* 代码过长 设置换行 `View -> Active Editor -> Use Soft Wraps`
* 设置Pycharm代码长度提示: [How do I set the maximum line length in PyCharm][2]: `File -> Settings -> Editor -> Code Style -> General: Right margin (columns)`

## 相关快捷键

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
* 左右切换Tab: `alt + command + 方向键`
* 切换Tab: `alt + tab`

## FAQ

### 显示/修改idea文件内容

idea文件及内容默认不再项目中显示,如果要修改`.idea`文件的内容: 有时候需要手动修改`.idea`文件,比如加了一个错误的单词到了项目的用户字典.可以通过左上角进行切换`Project`切换成`Project Files`,就会显示idea文件夹,修改对应的内容即可

### 远程开发调试代码

[pycharm ssh interpter No such file or directory][1]

---

[1]: https://stackoverflow.com/a/34359948/7152658
[2]: https://stackoverflow.com/a/17319775/7152658
