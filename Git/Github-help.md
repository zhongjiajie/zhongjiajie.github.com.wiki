# github help

[github help][1]是github针对用户的帮助文档,这里主要介绍了我所涉及的部分

## 英文相关

### 相关表达

* 新手: newbie
* 极好的(表示赞叹惊讶): awesome
* 会被覆盖: it will get shadowed
* 有一点奇怪: a little odd
* 但是有一个问题: one question though
* 一半的印象(用来形容有一点印象不确定的事): half-memories
* 范围规则(形容变量或函数的有效范围): scoping rules
* 用前面的而不是后面的: instead of
* 我的错: my bad, my fault
* jira相关的ISSUE: create jira ticket
* 深入进去挖掘原因: dig in to find out why
* 次要的,小的: minor
* 我们思考一下: thoughts
* 我的意见: my two cents, 通常用法是please find me two cents
* 重构: refactor .vs. refactoring
* 并发: concurrent
* 根据你的建议修改: updated code base on your recommendation
* 别的建议: additional advice
* jira中关于issue的分类有: improvement bug
* Good catch: 形容找得非常好
* alphabetical: 按照字母排序
* I couldn't disagree more: 我非常同意
* overwriting variables: 覆盖变量名
* Cheers: 表赞叹
* provide: 提供
* I would like to hear yours opinion
* inherit: 继承
* appropriate: 合适
* Thanks XXX for the clarification: 感谢XXX的澄清说明
* flaky test: 片状测试(单元测试/容易错误的测试?)[PR-4457][6]
* Don't get me wrong: I never think we have done well enough: 不要误会我的意思,我不认为我们已经做得很好了
* big thanks to someone: 非常感谢xx
* community over code: AFS 提倡 community over code （社区大于代码）

### 流行的缩写

* **LGTM**: looks good to me,自己没有意见.一般表示认为这个pr符合repo的要求
* **PTAL**: please take a look,希望别人过来看看自己的代码,一般在提了pr之后希望别人来review
* **WIP**: work in process, 正在进行中
* **ASAP**: as soon as possible,尽快
* **FYI**: for your information, 供您参考
* **WDYT**: what do you think, 你认为怎么样
* **thx**: thanks,感谢
* **PS**: post scrpit,后记

## emoji表情

[emoji表情][5]

## 搜索项目

## 创建代码段永久链接

[Creating a permanent link to a code snippet][4]有时候我们需要在repo或者在别的地方使用repo的代码块,就需要创建代码块链接.githu可以创建指向特定版本或者pr的任何代码行或者代码块链接.这个链接或本项目中以代码行显示,在别的项目中以url的形式显示:

* 找到代码的位置: 如果是分支中的,直接在分支中找,如果在pr中要先找到对应的pr
* 如果是单行代码点击行号变成高亮
* 如果是代码块的话点击首行变成高亮,然后按**shift**点击最后一行
* 点击`...`选择**Copy permalink**然后粘贴到要使用的地方

## 参与问题讨论和pr

[Collaborating with issues and pull requests][2]是关于如何参加到github社区的讨论,并提交pr的模块.

### 将别人的pr拉到自己的分支

### review pr

[Reviewing proposed changes in a pull request][3]是关于如何对别的pr进行review和discuss的部分.其流程大致是(review目前仅支持单行的review,显示的内容是选中行及选中行的前三行):

* 找到*pull requests*
* 点击*Files changed*查看别的贡献者进行了什么修改
* 点击*Files changed*中的修改行号旁边的*蓝色*评论按钮,此时有*suggestion*按钮对pr的代码进行建议
* 点击了*start review*之后review会处在*Pending*状态,此时可以点击*Start a new conversation*新增一个讨论,或者点击*finish your review*完成review
  * *start review*中写的内容会显示在review的里面(后面还有一个对整个review的总结),review的目的是对代码作出修改意见,或者询问作者为什么要增加这些代码不是别的.
* 在review没有发布(*comment*)前只对你可见,如果此时不想发布点击*cancel review*按钮
* 完成了review之后给出建议后需要submit review
* 点击*Files changed*,在改变的代码中点击*Review changes*
* 输入comment,总结你对这些意见更改的反馈内容
* 选择review的类型
  * Commnet: 留下常规的反馈,没有明确的统一或者要求.Select Comment to leave general feedback without explicitly approving the changes or requesting additional changes.
  * Approve: 提交review,并且同一合并pr.Select Approve to submit your feedback and approve merging the changes proposed in the pull request.
  * Request changes: 要完成你的反馈才能将pr合并到分支中.Select Request changes to submit feedback that must be addressed before the pull request can be merged.
* 点击*Submit review*

[1]: https://help.github.com/
[2]: https://help.github.com/categories/collaborating-with-issues-and-pull-requests/
[3]: https://help.github.com/articles/reviewing-proposed-changes-in-a-pull-request/
[4]: https://help.github.com/articles/creating-a-permanent-link-to-a-code-snippet/?from=singlemessage&isappinstalled=0
[5]: https://www.webfx.com/tools/emoji-cheat-sheet/
[6]: https://github.com/apache/airflow/pull/4457