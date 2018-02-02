# Git教程-廖雪峰

## quick start

```shell
#! /bin/usr/bash
# 在命令行中输入git看一下是否安装了git
git

# 创建一个文件夹learngit 进入文件夹 查看当前路径
mkdir learngit
cd learngit
pwd                       # /Users/michael/learngit

# 初始化仓库
# 通过git init命令把这个目录变成Git可以管理的仓库
git init                  # 当前目录下多了一个.git的目录  千万不要手动修改这个目录里面的文件，不然改乱了，就把Git仓库给破坏了
ls -ah                    # 如果ls没有看到 .git 可以用ls -ah查看隐藏的目录
# 使用Windows的童鞋要特别注意   记得把Notepad++的默认编码设置为UTF-8 without BOM即可

# 提交git仓库内容 （已经建立了一个readme.txt文档）
git add readme.txt                # 用命令git add告诉Git，把文件添加到仓库  "Unix的哲学是'没有消息就是好消息'"
git commit -m "你的备注提交信息"  # git commit告诉Git，把文件提交到仓库
# commit可以一次提交多次add的文件

# 回退和前进
git status                        # git status 掌握仓库当前的状态 看一下文件是否被修改 会提示你是否 add 是否 commit
git diff readme.txt               # git diff顾名思义就是查看difference 查看是否和自己修改的内容符合 然后add commit 最后查看git status 看是否全都提交

# 版本回退
git log                           # git log命令显示从最近到最远的提交日志
git log --pretty=oneline          # 只看上传时候的commitid 和 comment信息   注：commit id 很大 因为考虑分布式的原因 可以直接 `git log --oneline` 达到同样的目的
git reset --hard HEAD^            # 回退到上一个版本 HEAD 指针指向当前版本 HEAD^上一个版本 HEAD~100上100个版本 git log 查看当前版本库的状态
git reset --hard 3628164          # 回退后发现不如意 想要要回回退之前的版本 git reset --hard <commit id的一部分>
git reflog                        # git reflog用来记录你的每一次命令 可以看到全部的commit id 方便回退
```

## Git 的一些概念

### 工作区（Working Directory）

你电脑看到的目录

### 版本库（Repository）

工作区有一个隐藏目录**.git**，这个不算工作区，而是Git的版本库
Git的版本库里存了很多东西，其中最重要的就是称为stage（或者叫index）的暂存区，还有Git为我们自动创建的第一个分支master，以及指向master的一个指针叫HEAD

前面讲了我们把文件往Git版本库里添加的时候，是分两步执行的：
第一步是用 `git add` 把文件添加进去，实际上就是把文件修改添加到暂存区；此时已经进了git版本库 stage 区
第二步是用 `git commit` 提交更改，实际上就是把暂存区的所有内容提交到当前分支，提交给了当前的本地分支

你可以简单理解为，需要提交的文件修改通通放到暂存区，然后，一次性提交暂存区的所有修改

Git非常清楚地告诉我们，readme.txt被修改了，而LICENSE还从来没有被添加过，所以它的状态是Untracked # 修改了readme.txt 新增了LICENSE

### 管理修改

#### Git跟踪并管理的是修改，而非文件

第一次修改 -> git add -> 第二次修改 -> git commit  其实只是提交了第一次修改的结果 因为第二次没有通过add进入stage区
`git diff HEAD -- readme.txt` 工作区和版本库里面最新版本的区别

注： 只有修改了并且add到stage上的内容才会被管理和提交

### 撤销修改

`git checkout -- readme.txt` 把readme.txt文件在工作区的修改全部撤销 这里有两种情况 (都是回到了git版本库的最后修改转态)，命令会有两种情况：

* 一种是readme.txt已经添加到暂存区后，又作了修改，现在，撤销修改就回到添加到暂存区后的状态
* 一种是readme.txt自修改后还没有被放到暂存区，现在，撤销修改就回到和版本库一模一样的状态
* **注意**： 命令中的--很重要，没有--，就变成了“切换到另一个分支”的命令，我们在后面的分支管理中会再次遇到git checkout命令

`git reset HEAD readme.txt` 可以把暂存区的修改撤销掉（unstage），重新放回工作区 git reset命令既可以回退版本，也可以把暂存区的修改回退到工作区

### 删除文件

```shell
git add test.txt
git commit -m '增加了一个文件 测试删除操作'
rm test.txt  # 通常直接在文件管理器中把没用的文件删了，或者用rm命令删了
git status   # 告诉你哪些文件被删除了
# 真的要删除该文件
git rm test.txt
git commit -m '删除了文件test.txt'
# 发现删除错了文件
git checkout -- test.txt  # 退回版本库的文件
```

### 远程仓库

实际情况往往是这样，找一台电脑充当服务器的角色，每天24小时开机，其他每个人都从这个“服务器”仓库克隆一份到自己的电脑上，并且各自把各自的提交推送到服务器仓库里，也从服务器仓库中拉取别人的提交

#### 创建公钥私钥

`ssh-keygen -t rsa -C "youremail@example.com"` 创建SSH Key .ssh目录，里面有 **id\_rsa** 和 **id\_rsa.pub** 两个文件，这两个就是SSH Key的秘钥对，**id\_rsa** 是私钥，不能泄露出去，**id\_rsa.pub** 是公钥，可以放心地告诉任何人

#### 添加源城仓库

`git remote add origin git@server-name:path/repo-name.git` 远程库的名字就是origin 这个是git默认的叫法
`git push -u origin master` 本地库的内容推送到远程，用git push命令 实际上是把当前分支master推送到远程
我们第一次推送master分支时，加上了-u参数，Git不但会把本地的master分支内容推送的远程新的master分支，还会把本地的master分支和远程的master分支关联起来
`git push origin master` 之后我们可以直接用push origin master

#### 从远程库克隆

先在git远程库里面增加内容
`git clone git@github.com:michaelliao/gitskills.git` 也可以支持http协议 但是**最好使用ssh协议**使用https除了速度慢以外，还有个最大的麻烦是每次推送都必须输入口令，但是在某些只开放http端口的公司内部就无法使用ssh协议而只能用https

### 分支管理

你创建了一个属于你自己的分支，别人看不到，还继续在原来的分支上正常工作，而你在自己的分支上干活，想提交就提交，直到开发完毕后，再一次性合并到原来的分支上，这样，既安全，又不影响别人工作

**注意：**HEAD其实不是直接指向最近版本 而是先指向master然后再指向最近版本的

#### 创建与合并分支

有点难 可以通过下面[看图][1]

```shell
git checkout -b dev # 创建并切换分支dev 相当于  git branch dev 创建分支   git checkout dev 切换分支
git branch dev
git checkout dev    # 可从当前的分支切换回master git checkout master
git branch          # 查看当前分支 当前分支会有*号
创建并切换分支后 HEAD指针就会从master指向dev 以后做的修改都是在dev这个分支上的修改 master还是保持原来的可用性
等到dev分支add commit了很多东西 确定可以用了的时候 在把master 和 dev结合起来
git merge dev       # 将dev和master结合 HEAD指向两者的合集
git branch -d dev   # 删除了dev分支
git branch          # 查看是否只剩下master分支
```

#### 解决冲突

[看图][2]。如果在分支dev上修改了内容之后 master分支上也修改并且提交了内容 就会导致 `git merge` 这样的快速合并不行 就要转为手动合并

```shell
git merge dev       # 报错 显示两个分支都被修改了
git status          # 会提示我们同时修改了一个文件 此时可以直接看两个文件有什么不同的 cat vim
Git用 <<<<<<< ======= >>>>>>> 标记出不同分支的内容，我们修改如下后保存
git merge --abort   # 放弃当前的合并
解决了上面分支冲突的问题 我们再进行add 和 commit
git add readme.txt
git commit -m '解决了分支的问题'
git log --graph --pretty=oneline --abbrev-commit  # 可以看到分支是在哪里有重复的 在哪里解决了这个重复 日志是什么
```

#### 分支管理策略

[如图][3]

* master分支应该是非常稳定的，也就是仅用来发布新版本，平时不能在上面干活
* 那在哪干活呢？干活都在dev分支上，也就是说，dev分支是不稳定的，到某个时候，比如1.0版本发布时，再把dev分支合并到master上
* 你和你的小伙伴们每个人都在dev分支上干活，每个人都有自己的分支，时不时地往dev分支上合并就可以了

`git merge --no-ff -m "merge with no-ff" dev` 这样的话会把dev提交到master上面 并且保留dev分支 还可以写上日志

#### Bug分支

在你在dev工作的时候突然间有了bug要你处理 此时你还不能commit dev 因为工作还没有完成

```shell
# 前去解决bug
git status    # 查看当前分支情况 还没有完成 不能add 和 commit
git stash     # 将当前的内容保存起来  不用add 也不用 commit
git checkout master  # 可以返回master分支上面处理bug了
去master上面修复bug
git checkout -b issue-101
vim readme.txt
git add readme.txt
git commit -m "fix bug 101"
git checkout master
git merge --no-ff -m "merged bug fix 101" issue-101
git branch -d issue-101

# 解决完bug 切换回dev分支
git checkout dev
git status      # 发现分支是干净的
git stash list  # 查看刚刚保存的stash
# 有两种恢复方式
git stash apply # 恢复，但是恢复后，stash内容并不删除
git stash drop  # 删除stash
git stash pop   # 恢复的同时把stash内容也删了
# 你可以多次stash，恢复的时候，先用git stash list查看，然后恢复指定的stash，用命令
git stash apply stash@{0}
```

#### 删除分支

软件开发中，总有无穷无尽的新的功能要不断添加进来 feature 分支，但是当你开发完了 准备merge时候 经理和你说经费不够 不能增加新功能

```shell
git branch -d feature-vulcan  # 会报错 因为该分支还没有合并
git branch -D feature-vulcan  # 强行删除
```

### 多人协作

```shell
git remote      # 查看远程库的信息
git remote -v   # 显示更详细的信息
# 推送分支 master是发布版本 应该推送 dev是大家的开发版本 也应该推送
git push origin master
git push origin dev

# 当你的小伙伴从远程库clone时，默认情况下，你的小伙伴只能看到本地的master分支
git clone git@github.com:michaelliao/learngit.git
git branch      # * master
git checkout -b dev origin/dev  # 这样才能 创建远程origin的dev分支到本地

# 如果小伙伴同时在dev上面做了修改 那样你提交的时候就会报错
# Git已经提示我们，先用git pull把最新的提交从origin/dev抓下来，然后，在本地合并，解决冲突，再推送
git branch --set-upstream dev origin/dev # 先要指定本地的dev和远程的dev的连接
git pull        # 然后和本地写作那样解决冲突问题
```

### 标签管理

tag就是一个让人容易记住的有意义的名字，它跟某个commit绑在一起，能在检查和回退的时候更加便捷

```shell
git branch
git checkout master
git tag v1.0   # 对master打了一个标签 为 v1.0
git tag        # 查看所有的标签

# 想要打标签的同时增加标签对应的信息
git tag -a v1.4 -m "my version 1.4"

# 有时候，如果忘了打标签，比如，现在已经是周五了，但应该在周一打的标签没有打 怎么办呢
git tag v0.9 6224937  # 6224937 是commit id 这样就可以为已经过去的commit打标签
git show <tagname>    # 查看这个标签对应的commit id的信息
```

### git查看远程版本库日志

`git log origin/master -n 3` 最近的三条日志

## Ref
[1]: http://www.liaoxuefeng.com/wiki/0013739516305929606dd18361248578c67b8067c8c017b000/001375840038939c291467cc7c747b1810aab2fb8863508000
[2]: http://www.liaoxuefeng.com/wiki/0013739516305929606dd18361248578c67b8067c8c017b000/001375840202368c74be33fbd884e71b570f2cc3c0d1dcf000
[3]: http://www.liaoxuefeng.com/wiki/0013739516305929606dd18361248578c67b8067c8c017b000/0013758410364457b9e3d821f4244beb0fd69c61a185ae0000