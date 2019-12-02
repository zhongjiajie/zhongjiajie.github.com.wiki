# github help

[github help][0]是github官方针对用户的帮助文档

## github写作指南

### 常用链接

* [github-Basic writing and formatting syntax][2]: 基本的github markdown 语法
* [github-Working with advanced formatting][3]: 进阶写法：表格、网址、代码的编写
  * [github-Organizing information with tables][4]: 包括了制作表格，表格中格式化，内容的对齐
  * [github-Autolinked references and URLs][5]: 基本的网址链接，github ISSUE 和 PR 的链接
  * [github-Creating and highlighting code blocks][6]: 基本的代码写法和有高亮的代码写法
  * [github-Creating a permanent link to a code snippet][17]: 创建代码永久链接.github可以创建指向特定版本 PR的任何代码行或者代码块链接.这个链接或本项目中以代码行显示,在别的项目中以url的形式显示:
    * 找到代码的位置: 如果是分支中的,直接在分支中找,如果在pr中要先找到对应的pr
    * 如果是单行代码点击行号变成高亮
    * 如果是代码块的话点击首行变成高亮,然后按**shift**点击最后一行
    * 点击`...`选择**Copy permalink**然后粘贴到要使用的地方
* [github-EMOJI CHEAT SHEET][7]: github 中使用 emoji 表情
* [github help wiki][8]: 关于 github wiki 的写法
  * [github-Adding wiki pages via the online interface][9]: 怎么创建新的 wiki page
  * [github-Adding and editing wiki pages locally][10]: 怎么在本地编辑 wiki
  * [github-Adding images to wikis][11]: wiki中增加图片
  * [github-Adding links to wikis][12]: wiki中增加link
  * [personal gist-github-wiki-how-to][13]: 介绍作者怎么应用 wiki
  * [good wiki example-Boostnote][14]: Boostnote 通过自定义 sidebar 完成了 wiki 的树形结构目录

### FAQ-写作

* 代码过时了,会在源代码上面加一条横线,用两个`~`包裹 ~~Map map = new HashMap();~~
* 怎么通过链接跳转到markdown别的标题[How to link to a named anchor in Multimarkdown][1]: `## 1.1 Hello World 要转成 [Link](#11-hello-world)`
* 引用github中文件的内容,只节选部分内容.如果是单行`#L<line-number>`如果是多行`#L<from-line-number>-L<to-line-number>`

## 开发者相关

### 表达相关

#### 表达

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
* 形容找得非常好: Good catch
* 按照字母排序: alphabetical
* 我非常同意: I couldn't disagree more
* 覆盖变量名: overwriting variables
* 表赞叹: Cheers
* 提供: provide
* I would like to hear yours opinion
* 继承: inherit
* 合适: appropriate
* 感谢XXX的澄清说明: Thanks XXX for the clarification
* 片状测试(单元测试/容易错误的测试?)[PR-4457][19]: flaky test
* Don't get me wrong, I never think we have done well enough: 不要误会我的意思,我不认为我们已经做得很好了
* big thanks to someone: 非常感谢xx
* community over code: AFS 提倡 community over code （社区大于代码）
* 理解不正确: or I understand incorrectly
* 感谢提出这个想法: thanks for brining this up
* 通过某人澄清: Clarify with someone
* 如果我错了请指正: Correct me if I'm wrong
* 谢谢你保持警惕: Thanks for being vigilant
* 对这个更改没有太强力的建议: Don't have very strong opinion on whether to change the context like this

#### 缩写

* **LGTM**: looks good to me,自己没有意见.一般表示认为这个pr符合repo的要求
* **PTAL**: please take a look,希望别人过来看看自己的代码,一般在提了pr之后希望别人来review
* **WIP**: work in process, 正在进行中
* **ASAP**: as soon as possible,尽快
* **FYI**: for your information, 供您参考
* **WDYT**: what do you think, 你认为怎么样
* **thx**: thanks,感谢
* **PS**: post scrpit,后记

### 搜索项目

* `path:app/public`: 在app/public directory目录下搜索
* `extension:css`: 只找 css 文件的代码
* `filename:.vimrc commands`: 搜索 文件名匹配.vimrc 并且包含commands的代码
* `in:file`: 文件中包含***的代码
* `in:path`: 路径中包含***的代码
* `language:python`: python相关项目
* `stars:>300`: 项目stars数大于300
* `size:>200000`: 项目大小超过 200kb
* `fork:true`: 被fork过
* `minitest filename:test_helper path:test language:ruby`: 在test目录中搜索包含minitest且文件名匹配"test_helper"的ruby代码

## FAQ

### review PR

[github help-Reviewing proposed changes in a pull request][16]是关于如何对别的pr进行review和discuss的部分.其流程大致是(review目前仅支持单行的review,显示的内容是选中行及选中行的前三行):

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

### 怎么在review中引用多行代码

根据[How to select/comment on a range of lines in github pull request][22]得知,目前github暂不支持这个功能

### 参与问题讨论和pr

* 如何参加到github社区的讨论,并提交pr的模块: [Collaborating with issues and pull requests][15]

#### 将别人的pr拉到自己的分支

[github help-Checking out pull requests locally][20]

* `git fetch origin pull/ID/head:BRANCHNAME`: 将PR拉取到本地
* `git checkout BRANCHNAME`: 切换到本地分支

### 创建一个draft的PR

[如何创建draft-PR][21]: 创建成为draft的PR不能被merge,直到将这个PR的Draft标签去掉

### 创建Co-authored的提交

如果一个commit涉及到了多个作者,可以使用github的`Co-authored-by`功能,详见[creating-a-commit-with-multiple-authors][23],即在commit信息中增加合作者名称`Co-authored-by: name <name@example.com>`,相关的真实案例见[AIRFLOW-5749][24]

### 创建一个draft PR

在[创建PR][26]的时候不要直接创建,而是使用`Create Draft Pull Request,`的方式创建,就是一个`draft PR`,如果PR已完成,可以让大家帮忙查看了,就可以使用[changing-the-stage-of-a-pull-request][25]修改PR的状态

---

[0]: https://help.github.com
[1]: https://stackoverflow.com/a/38507669/7152658
[2]: https://help.github.com/articles/basic-writing-and-formatting-syntax/
[3]: https://help.github.com/articles/working-with-advanced-formatting/
[4]: https://help.github.com/articles/organizing-information-with-tables/
[5]: https://help.github.com/articles/autolinked-references-and-urls/
[6]: https://help.github.com/articles/creating-and-highlighting-code-blocks/
[7]: https://www.webpagefx.com/tools/emoji-cheat-sheet/
[8]: https://help.github.com/categories/wiki/
[9]: https://help.github.com/articles/adding-wiki-pages-via-the-online-interface/
[10]: https://help.github.com/articles/adding-and-editing-wiki-pages-locally/
[11]: https://help.github.com/articles/adding-images-to-wikis/
[12]: https://help.github.com/articles/adding-links-to-wikis/
[13]: https://gist.github.com/subfuzion/0d3f19c4f780a7d75ba2
[14]: https://github.com/BoostIO/Boostnote/wiki
[15]: https://help.github.com/categories/collaborating-with-issues-and-pull-requests/
[16]: https://help.github.com/articles/reviewing-proposed-changes-in-a-pull-request/
[17]: https://help.github.com/articles/creating-a-permanent-link-to-a-code-snippet/?from=singlemessage&isappinstalled=0
[19]: https://github.com/apache/airflow/pull/4457
[20]: https://help.github.com/en/articles/checking-out-pull-requests-locally
[21]: https://github.blog/2019-02-14-introducing-draft-pull-requests/
[22]: https://stackoverflow.com/a/51286724/7152658
[23]: https://help.github.com/en/github/committing-changes-to-your-project/creating-a-commit-with-multiple-authors
[24]: https://github.com/apache/airflow/pull/6418
[25]: https://help.github.com/en/github/collaborating-with-issues-and-pull-requests/changing-the-stage-of-a-pull-request
[26]: https://help.github.com/en/github/collaborating-with-issues-and-pull-requests/creating-a-pull-request
