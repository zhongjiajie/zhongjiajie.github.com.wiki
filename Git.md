# Git

## Git配置

* change git default editor: `git config --global core.editor vim`
* make git print chinese: `git config --global core.quotepath false`

## FAQ

* [git 每次提醒要输入用户名和密码](https://stackoverflow.com/questions/6565357/git-push-requires-username-and-password)
* [git warning push default is unset its implicit value is changing](https://stackoverflow.com/questions/19720711/git-warning-push-default-is-unset-its-implicit-value-is-changing)
* [How to not leave trailing whitespace (using your editor or Git)](https://makandracards.com/makandra/11541-how-to-not-leave-trailing-whitespace-using-your-editor-or-git): 客户端`git diff --check`，或编辑 git 的 pre-commit hook