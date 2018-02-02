# Git相关积累

## Base

### 配置

* `git config --global alias.lg "log --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit --date=relative"` 让log样式更加好看
* `git config --global alias.rlg "reflog --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit --date=relative"` 个性化 reflog 的输出
* `git config --global core.quotepath false` 设置显示中文文件名
* `git config --global color.ui true` 开启给 Git 输出着色
* windows下git bash[中文乱码][1]解决办法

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

### Other

* 删除远程分支
  * 方法一
    * 查看远程分支： `git branch -r`
    * 删除远程分支： `git branch -r -d <your_branch>` `git push origin :<your_branch>`
* Git恢复所有被删除的文件 `git ls-files -d | xargs echo -e | xargs git checkout --`
* 合并两个不同的git
  * **merge**合并两个 git 仓库并按照 commit 的顺序排序，merge或pull refusing to merge unrelated histories （添加选项 --allow-unrelated-histories）
  * **Rebase** `git rebase patch` 会将patch的commit拼接到master后面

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