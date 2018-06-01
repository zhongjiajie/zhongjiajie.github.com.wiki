# Git相关积累

## Base

### 配置

* `git config --global alias.lg "log --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit --date=relative"` 让log样式更加好看
* `git config --global alias.rlg "reflog --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit --date=relative"` 个性化 reflog 的输出
* `git config --global core.quotepath false` 设置显示中文文件名
* `git config --global color.ui true` 开启给 Git 输出着色
* `git config core.fileMode false` 关闭追踪文件权限
* windows下git bash[中文乱码][1]解决办法

### commit

* git想要提交不加提交信息`git commit -a --allow-empty-message -m ''`,或者配置全局别名`git config --global alias.nmcommit 'commit -a --allow-empty-message -m ""'`[Git commit with no commit message][22]

### Change commit

* [How to modify a specified commit in git][2] `git rebase -i sha-1` `modify pick to edit` `git rebase --continue`
* [Change commit author at one specific commit][3] `git commit --amend --author="Author Name <email@address.com>"`

### Log

* [Git 基础 - 查看提交历史][4] `git log` `git log -p -2 <filename>` `git log --stat`
* [个性化你的 Git Log 的输出格式][5] `git log --pretty=format:"%h %ci %cn %ce %s"` 参数分别是： 哈希 日期 名称 邮箱 概述
* 查看短log: `git shortlog -nes` 参数为： 短log name + email + summary
* 查看某个具体的commit内容： `git show sha-1`

### Reflog

* `git reflog`
* `git reflog --format='%C(auto)%h %<|(17)%gd %C(blue)%ci%C(reset) %s <%an %ae>'` 格式化reflog的输出

### Rebase

* [Change first commit of project with Git? [duplicate]][6] `git rebase -i --root`

### Clone

* `git clone` 不会直接 clone dev 分支，如需要。clone后 `git branch -a` 再 `git checkout -b dev origin/dev`
* `git clone -b mybranch --single-branch git://sub.domain.com/repo.git`: [Clone only one branch][13]
* `git clone https://username:password@github.com/username/repository.git`: [git clone with username and password][14]
* 只想获取最后一次commit的内容[Using git to get just the latest revision][23]`git clone --depth=1 <remote_repo_url>`

### Fetch pull

* [Git fork 项目后，上游项目更新了][7]，更新自己的项目，先新建一个上游分支，再拉去分支内容 `git remote upstream` `git fetch upstream` `git merge upstream/master` `git push origin master`
* [Git fetch和git pull区别][8]: fetch 只拉取远程commit数据，改变了remote里面的commit id，不会自动合并；pull拉取最新commit并将其merge

### push

* 将本地新建的branch关联到remote `git push --set-upstream origin <your_branch_name>` `git -u origin master`
* [Git本地仓库与Github远程仓库关联][9] `git remote add origin <your_github_ssh>` `git push -u origin master`
* [git回滚到任意版本][10] 并强行提交比 remote 后的分支 `git reset -hard <commit_id>` `git push -f origin`

### init

* 本地 git 不能 push 提示no work tree [git push被拒绝的处理方式][11] `git --bare init` 生成裸库

### Diff

* `git diff origin/branch-1` 比较branch-1本地分支和远端分支的区别
* `git diff` 比较版本库文件和缓冲区文件（没有add）的区别
* `git diff <$id1> <$id2>` 比较两次提交之间的差异
* `git diff <branch1>..<branch2>` 在两个分支之间比较
* `git diff --staged` 比较暂存区和版本库差异

### Stash

* `git stash` 当前分支所有没有 commit 的代码先暂存起来
* `git stash list` 查看当前branch的stash记录
* `git stash apply` 恢复stash之前的记录
* `git stash drop` 删除上一条stash
* `git stash pop` 恢复并删除
* `git stash clear` 清空stash
* 推荐的回复存储方式是`git stash apply`查看是否正确后,再`git stash drop`

## Reset

* 上一个commit部分有错误想要修改上一个错误[How to undo the most recent commits in Git][17]:`git reset --soft HEAD~1`soft会保持当前commit的内容没有变[reset用soft和hard的区别][18]

## .gitignore

* 你要提交一个在`.gitignore`里面的文件,可以用`git add -f file_name.ext`,典型的场景是项目有一个配置文件,项目远端是生产的配置文件或者配置文件的模板,开发是本地的配置文件.但是如果项目扩展remote配置文件的可配置项可能会增多,就要强行修改
* gitignore文件有问题,导致文件一直不能被追踪,查看是哪条语句写得有问题`git check-ignore -v file_name.ext`[廖雪峰-git忽略特殊文件][21]
* [A collection of useful .gitignore templates][20]
* 最新版本的git中的`.gitignore`可以忽略自己本身,不用去编辑`.git/info/exclude`文件[.gitignore gitignore itself][19]
* gitignore的写法

  | 符号 | 含义 |
  | ----- | ----- |
  | `/` | 目录 开头表示根目录 |
  | `*` | 多个通配符 |
  | `?` | 单个通配符 |
  | `[]` | 单个字符匹配列表 |
  | `!` | 不忽略追踪的文件或目录 |

### Other

* 删除远程分支
  * 方法一
    * 查看远程分支： `git branch -r`
    * 删除远程分支： `git branch -r -d <your_branch>` `git push origin :<your_branch>`
* Git恢复所有被删除的文件 `git ls-files -d | xargs echo -e | xargs git checkout --`
* 合并两个不同的git
  * **merge**合并两个 git 仓库并按照 commit 的顺序排序，merge或pull refusing to merge unrelated histories （添加选项 --allow-unrelated-histories）
  * **Rebase** `git rebase patch` 会将patch的commit拼接到master后面
* 重命名git追踪的文件 `git mv <folder|file> <folder|file>`如果是更改大小写但是平台是不区分大小写的话要引入中间变量`git mv src_file tmp; git mv tmp dest_file`[In a Git repository, how to properly rename a directory][15]
* gitlab在分支merge的时候会显示各个merge的基本信息[gitlab设置分支merge时合并所有commit保持历史干净][16]

### Git相关图片

* [[/img/git-cheat-sheet.png|git-cheat-sheet]]
* [[/img/git-four-status-command.png|git-four-status-command]]
* [[/img/git-work-with-open-source.png|git-work-with-open-source]]
* [[/img/gitflow.png|gitflow]]
* [[/img/gitflow.png|gitflow]]

## Ref

* [windows下git bash中文乱码解决办法][1]
* [sto: How to modify a specified commit in git][2]
* [sto: Change commit author at one specific commit][3]
* [Git 基础 - 查看提交历史][4]
* [个性化你的 Git Log 的输出格式][5]
* [sto: Change first commit of project with Git? [duplicate]][6]
* [Github 上怎样把新 commits 使用在自己的 fork 上][7]
* [git pull 和 git fetch的区别][8]
* [Git本地仓库与Github远程仓库关联][9]
* [git回滚到任意版本][10]
* [git push被拒绝的处理方式][11]
* [git命令行删除远程分支][12]
* [Clone only one branch][13]
* [git clone with username and password][14]
* [In a Git repository, how to properly rename a directory][15]
* [gitlab设置分支merge时合并所有commit保持历史干净][16]
* [How to undo the most recent commits in Git][17]
* [reset用soft和hard的区别][18]
* [.gitignore gitignore itself][19]
* [github - A collection of useful .gitignore templates][20]
* [廖雪峰-git忽略特殊文件][21]
* [Git commit with no commit message][22]
* [Using git to get just the latest revision][23]

[1]: http://blog.csdn.net/u013068377/article/details/52168434
[2]: https://stackoverflow.com/questions/1186535/how-to-modify-a-specified-commit-in-git
[3]: https://stackoverflow.com/questions/3042437/change-commit-author-at-one-specific-commit
[4]: https://git-scm.com/book/zh/v2/Git-%E5%9F%BA%E7%A1%80-%E6%9F%A5%E7%9C%8B%E6%8F%90%E4%BA%A4%E5%8E%86%E5%8F%B2
[5]: https://ruby-china.org/topics/939
[6]: https://stackoverflow.com/questions/2246208/change-first-commit-of-project-with-git
[7]: https://www.zhihu.com/question/20393785/answer/30725725
[8]: https://www.zhihu.com/question/38305012
[9]: http://www.cnblogs.com/tinyphp/p/5025311.html
[10]: http://www.cnblogs.com/wancy86/p/5848024.html
[11]: http://blog.csdn.net/xinguimeng/article/details/45460491
[12]: http://blog.csdn.net/furzoom/article/details/53002699
[13]: https://stackoverflow.com/a/14930421/7152658
[14]: https://stackoverflow.com/a/10054470/7152658
[15]: https://stackoverflow.com/a/11183844/7152658
[16]: https://docs.gitlab.com/ee/user/project/merge_requests/squash_and_merge.html
[17]: https://stackoverflow.com/questions/927358/how-to-undo-the-most-recent-commits-in-git
[18]: https://stackoverflow.com/a/6866485/7152658
[19]: https://stackoverflow.com/a/10728244/7152658
[20]: https://github.com/github/gitignore
[21]: https://www.liaoxuefeng.com/wiki/0013739516305929606dd18361248578c67b8067c8c017b000/0013758404317281e54b6f5375640abbb11e67be4cd49e0000
[22]: https://stackoverflow.com/a/6218255/7152658
[23]: https://stackoverflow.com/a/1210012/7152658