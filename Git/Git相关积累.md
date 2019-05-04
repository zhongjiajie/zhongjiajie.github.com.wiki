# Git相关积累

## base

### 配置

#### core

* 关闭追踪文件权限: `git config --global core.fileMode false`
* 启动大小写敏感: `git config core.ignorecase false`
* 显示中文文件名: `git config --global core.quotepath false`
* 默认的编译器: `git config --global core.editor "vim"`

#### 提高效率

* log更全更好看: `git config --global alias.lg "log --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit --date=relative"`
* reflog个性化输出: `git config --global alias.rlg "reflog --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit --date=relative"`
* 开启给 git 输出着色: `git config --global color.ui true`
* `git config credential.helper store`: 保存需要输入账户密码的链接,例如以https的方式链接的,设置了credential.helper store之后只要再输入一次账户密码就会记住了
* windows中文乱码解决办法: [中文乱码][1]

### commit

* 允许提交commit信息为空[Git commit with no commit message][22]:
  * 仅这次提交为空`git commit -a --allow-empty-message -m ''`
  * 设置全局别名`git config --global alias.nmcommit 'commit -a --allow-empty-message -m ""'`
* 修改上次提交的内容
  * 修改上一次提交的作者信息[Change commit author at one specific commit][3]: `git commit --amend --author="Author Name <email@address.com>"`
  * 增加文件到上一个commit: `git add [file]; git commit --amend --no-edit`增加`--no-edit`表示不修改上一次提交的commit信息

### remote

* 查看remote: `git remote`, `git remote -v`
* 增加远程仓库: `git remote add origin git@server-name:path/repo-name.git`origin为默认远程仓库名,可以自定义,多个远程仓库类似github上fork了原仓库同时要追踪原仓库的变化时,可以增加一个`upstream`分支,定期更新该分支并合并`origin`对应的分支,[github Collaborating - Configuring a remote for a fork][29]
* 删除remote: `git remote remove <your_remote_name>`
* 修改remote名称: `git remote rename <old> <new>`
* 修改分支对应的地址[How to change remote origin from Git][26]: `git remote set-url origin git://<new.url.here>`
* 同步upstream内容到origin[github Collaborating - Syncing a fork][30]用于fork开源项目并对其进行二次开发的同步更新
  * 从upstream中更新: `git fetch upstream`
  * 将master rebase 在upstream/master 上: `git checkout master; git rebase upstream/master`
  * merge to master: `git checkout master; git merge upstream/master`,这个操作会将fork/master内容同步成upstream/master的情况,**且会将本地的提交放到最git log的最前**

### branch

* 列出分支: 本地分支`git branch`及全部`git branch -a`
* 查看分支及对应的远程分支: `git branch -v`及`git branch -vv`[Find out which remote branch a local branch is tracking][27]
* 新建分支:
  * 新建分支: `git branch <new_branch> <src_branch>`从src_branch创建一个新的分支new_branch
  * 新建分支同时切换分支: `git checkout -b <new_branch> <src_branch>`
* 删除分支:
  * 删除本地分支: `git branch -d <branch>`
  * 强行删除没有合并的分支: `git branch -D <branch>`
  * 删除远程分支: `git push oririn :<branch>`或者`git push --delete origin <brancbranchhName>`推荐使用后者(`--delete`可改成`-d`)
  * 如果一个分支合并到master后,正确的删除方式是:
    * 远程分支仍存在: `git push origin --delete <branch>`然后`git branch -D <branch>`
    * 远程分支合并后在github/gitlab的PR页面已经删除: `git fetch origin -p`然后`git branch -D <branch>`
* 远程分支已删除但是本地还有`remote/[origin|upstream]/<branch>`暂存在本地的远程分支,[类似这个][33]: `git pull -p`或者`git fetch -p`,`-p`是`prune`的缩写,所以也可以直接使用`git pull/fetch prune`
* 远程分支没有删除,本地分支有`remote/<origin|upstream>/<branch>`,但是想要删除这部份分支:
  * `git branch --delete --remoets <remote|upstream>/<branch>`,或者使用缩写命令`git branch -dr <remote>/<branch>` # Delete a local remote-tracking branch

### log

* [Git 基础 - 查看提交历史][4]:
  * `git log`: 简单的查看日志命令
  * `git show sha-1`: 查看指定哈希值的日志
  * `git log -p -2 <filename>`: 查看某个文件(可选)的近两次提交
  * `git log --stat`: 查看日志同时查看每个commit修改了什么内容和改变了多少行
* [个性化你的 Git Log 的输出格式][5] `git log --pretty=format:"%h %ci %cn %ce %s"` 参数分别是： 哈希 日期 名称 邮箱 概述
* 查看短log: `git shortlog -nes` 参数为： 短log name + email + summary

### reflog

reflog是数据回复工具,在使用Git的过程中,有时会不小心丢失commit信息,这时可以使用reflog进行数据恢复

* `git reflog`
* `git reflog --format='%C(auto)%h %<|(17)%gd %C(blue)%ci%C(reset) %s <%an %ae>'` 格式化reflog的输出

### rebase

* `git rebase <master|upstream/master>`: 当前的bug或者featrue分支完成开发,rebase到master|upstream/master做好向远端提交的准备
* `git rebase -i HEAD^`: 发现上一个提交错了,或者review了代码后需要修改,可以rebase上一个commit,会保留之前的修改和commite message.完成后使用`git add.; git rebase --continue`.但是部分社区不喜欢rebase,喜欢根据review新建一个commit提交到对branch,从而避免重复review
* `git rebase --abort`
* `git rebase --skip`: rebase过程中解决了conflict发现和上一个rebase内容一样(即完全舍弃了来自conflict分支的内容),这时使用`git rebase --skip`进去下一步
* [Change first commit of project with Git? [duplicate]][6] `git rebase -i --root`
* [How to modify a specified commit in git][2] `git rebase -i sha-1` `modify pick to edit` `git rebase --continue`

### clone

* `git clone` 不会直接 clone dev 分支，如需要。clone后 `git branch -a` 再 `git checkout -b dev origin/dev`
* `git clone -b mybranch --single-branch git://sub.domain.com/repo.git`: [Clone only one branch][13]
* `git clone https://username:password@github.com/username/repository.git`: [git clone with username and password][14]
* 只想获取最后一次commit的内容[Using git to get just the latest revision][23]`git clone --depth=1 <remote_repo_url>`
* 使用https/http方式且配置上用户名和密码的clone,遇到特殊符号会报错,因为这种方式是用url的方式链接的,需要对特殊符号进行url编码,编码之后便不会报错,详见[Escape @ character in git proxy password][28]

### fetch pull

* [Git fork 项目后，上游项目更新了][7]，更新自己的项目，先新建一个上游分支，再拉去分支内容 `git remote upstream` `git fetch upstream` `git merge upstream/master` `git push origin master`
* [Git fetch和git pull区别][8]: fetch 只拉取远程commit数据，改变了remote里面的commit id，不会自动合并；pull拉取最新commit并将其merge
* 项目成员新建了一个PR,你想要吧这个PR从远端拉到本地review: `git fetch origin/upstream pull/ID/head:BRANCHNAME`

### push

* 将本地新建的branch关联到remote `git push --set-upstream origin <your_branch_name>` `git -u origin master`
* [Git本地仓库与Github远程仓库关联][9] `git remote add origin <your_github_ssh>` `git push -u origin master`
* [git回滚到任意版本][10] 并强行提交比 remote 后的分支 `git reset -hard <commit_id>` `git push -f origin`

### init

* 本地 git 不能 push 提示no work tree [git push被拒绝的处理方式][11] `git --bare init` 生成裸库

### diff

* `git diff [filename]` 比较工作目录(Working tree)和暂存区(staged index)文件的区别
* `git diff --cached [filename]` 比较暂存区(staged index)和上次提交(HEAD)快照的区别
* `git diff HEAD` 比较工作目录(Working tree)和上次提交(HEAD)
* `git diff origin/branch-1 [filename]` 比较branch-1本地分支和远端分支的区别
* `git diff <commit_id1> <commit_id2>` 比较同一分支上两个commit的diff
* `git diff <branch1> <branch2>` 比较两个分支上最新的提交的diff
* `git diff --stat` 查看简单的diff结果,通过文件的方式显示
* `git diff HEAD^ HEAD` 查看上次和上上次提交的差别
* `git diff --no-index filename_1 filename_2`: 通过git比较linux文件的差异,不用两个文件在git的仓库中
* 查看两个分支的不同:
  * [查看修改了什么文件][32]: `git diff --name-status <BRANCH_ONE>..<BRANCH_TWO>`,如果是当前分支和master`git diff --name-status master`
  * [查看具体修改的文件内容][31]: `git diff <BRANCH_ONE>..<BRANCH_TWO>`

### stash

stash的存储方式是stack,所以最新的暂存信息会存储在最上面,`stash@{<stash_num>}`的值越小

* `git stash` 当前分支所有没有 commit 的代码先暂存起来
* `git stash save <stash_name>` 将当前的修改暂存起来 并将暂存重命名为`<stash_name>`
* `git stash apply stash^{/<regex>}` find the stash by name using git's regular expression syntax by `stash^{/<regex>}` and apply stash [How to name and retrieve a stash by name in git][24]
* `git stash list` 查看当前branch的stash记录
* `git stash apply stash@{<stash_num>}` 恢复stash之前的记录
* `git stash drop` 删除上一条stash
* `git stash pop` 恢复并删除
* `git stash clear` 清空stash
* 推荐的回复存储方式是`git stash apply`查看是否正确后,再`git stash drop`
* 在从stash恢复前查看stash里面和本地的不同[See what's in a stash without applying it][25]: 显示最新stash内容的区别`git stash show -p` 显示指定stash内容的区别`git stash show -p stash@{2}`
* `git stash drop <stash@{N}>`: 删除指定的git stash

## reset

* 上一个commit部分有错误想要修改上一个错误[How to undo the most recent commits in Git][17]:`git reset --soft HEAD~1`soft会保持当前commit的内容没有变[reset用soft和hard的区别][18]

## tag

Git 使用两种主要类型的标签：

* **轻量标签**(lightweight): 轻量标签很像一个不会改变的分支 - 它只是一个特定提交的引用
* **附注标签**(annotated): 附注标签是存储在 Git 数据库中的一个完整对象。它们是可以被校验的；其中包含打标签者的名字、电子邮件地址、日期时间；还有一个标签信息；并且可以使用 GNU Privacy Guard （GPG）签名与验证。 通常建议创建附注标签，这样你可以拥有以上所有信息；但是如果你只是想用一个临时的标签，或者因为某些原因不想要保存那些信息，轻量标签也是可用的

* 查看所有tag: `git tag`
* 为当前commit打上tag: `git tag v1.1`
* 为指定的(一般为过去的)commit打上tag: `git tag v1.1 6224937`
* 打tag的同时为tag增加说明: `git tag -a v1.1 -m "my tag message of tag 1.1"`
* 查看某个tag对应的commit id: `git show v1.1`
* 将本地其中的标签推动到远端: `git push origin v1.1.0`
* 将本地所有的tag推送到远端: `git push origin --tags`
* 删除本地的tag: `git tag -d <tagName>`
* 删除远端的tag: `git push --delete origin <tagName>`
* 删除类似的tag,如`2.0.0-*`样式的tag: `git tag --list '2.0.0-*' | xargs -I % echo "git tag -d %; git push --delete origin %" | sh`
* checkout检出标签: 在 Git 中你并不能真的checkout一个标签,因为它们并不能像分支一样来回移动,可以使用`git checkout -b <branchname> <tagname>` 在特定的标签上创建一个新分支

## clean

清除某些内容

-f - force
-d - directories too
-x - remove ignored files too ( don't use this if you don't want to remove ignored files)

* `git clean -n`: 查看有什么内容会删除但是不会进行实际的删除操作
* `git clean -fdx`: 强行删除untracked的文件及文件夹,包括ignore的文件/文件夹
* `git clean -fdxi`: 与上面类似但是进入交互性命令行进行删除

## cherry-pick

Apply the changes introduced by some existing commits

```sh
git cherry-pick [--edit] [-n] [-m parent-number] [-s] [-x] [--ff]
        [-S[<keyid>]] <commit>…​
git cherry-pick --continue
git cherry-pick --quit
git cherry-pick --abort
```

* `-x`: 保留原来的commit hash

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

### other

* 删除远程分支
  * 方法一
    * 查看远程分支： `git branch -r`
    * 删除远程分支： `git branch -r -d <your_branch>` `git push origin :<your_branch>`
* Git恢复所有被删除的文件 `git ls-files -d | xargs echo -e | xargs git checkout --`
* git回复所有被修改的文件 `git ls-files -m | xargs echo -e | xargs git checkout --`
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
* [How to name and retrieve a stash by name in git][24]
* [See what's in a stash without applying it][25]
* [How to change remote origin from Git][26]
* [Find out which remote branch a local branch is tracking][27]
* [Escape @ character in git proxy password][28]
* [github Collaborating - Configuring a remote for a fork][29]
* [github Collaborating - Syncing a fork][30]
* [SO-Comparing two branches in Git][31]
* [SO-Showing which files have changed between two revisions][32]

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
[24]: https://stackoverflow.com/a/11688523/7152658
[25]: https://stackoverflow.com/a/10726185/7152658
[26]: https://stackoverflow.com/a/16330439/7152658
[27]: https://stackoverflow.com/a/12538667
[28]: https://stackoverflow.com/a/6172831/7152658
[29]: https://help.github.com/articles/configuring-a-remote-for-a-fork/
[30]: https://help.github.com/articles/syncing-a-fork/
[31]: https://stackoverflow.com/a/9834872/7152658
[32]: https://stackoverflow.com/a/822859/7152658
[33]: https://stackoverflow.com/a/5096739/7152658