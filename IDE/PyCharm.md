# PyCharm

## 相关设置

* 代码过长 设置换行 `View -> Active Editor -> Use Soft Wraps`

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

## 远程开发、调试代码

[pycharm ssh interpter No such file or directory][1]

## git 图形化相关

### commit

* 将当前内容增加到上一个commit中,即`git add <content>; git commit --amend`: 下侧栏`version control`,右侧栏`commit`,右侧`Amend commit`将当前commit amend到上一个commit

### merge

各种merge: `VSC -> Git -> Merge Changes`,在**Branches to merge**中选择对应的分支,选择merge的strategy,然后点击merge

### reword

即`git commit --amend`: 下侧栏`version control -> Log`在对应的commit信息点击,选择`Reword`

### stash

* stash当前内容,即`git stash save "<stash-name>"`: `VSC -> Git -> Stash Changes`
* 从stash恢复需要的内容,即`git stash apply stash@{0}`: `VSC -> Git -> UnStash Changes`选择对应的stash信息,然后点击`apply stash`
* 删除 清空 查看stash,即`git stash drop/view/clear`: `VSC -> Git -> UnStash Changes`

### rebase

* rebase on master,即`git rebase master`: `VSC -> Git -> rebase`在onto中选择对应rebase on的分支,一般是master,点击rebase

### cherry pick

* 从别的分支中cherry pick内容到对应分支: 下侧栏`version control -> Log`,通过`Branch -> Local`切换到想要pick的分支(要非当前分支),出现了**commit message**之后通过`ctrl/shift`点击选择需要的commit,点击`Cherry-Pick`

### revert

* 撤销之前的commit: 下侧栏`version control -> Log`在对应的commit信息点击,选择`Revert`

### reset

* 将当前分支reset到某个commit: 下侧栏`version control -> Log`在对应的commit信息点击,选择`Reset Current Branch to Here`

### branch

* 删除 重命名 对比 merge into current branch: 右下角`Git: <Branch-name>`点击对应branch,电价

## FAQ

* 修改`.idea`文件的内容: pycharm默认不显示`.idea`文件,有时候需要手动修改`.idea`文件,比如加了一个错误的单词到了项目的用户字典.可以通过左上角进行切换`Project`切换成`Project Files`

---

[1]: https://stackoverflow.com/a/34359948/7152658
