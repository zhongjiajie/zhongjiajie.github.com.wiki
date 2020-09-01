# vscode

## install

* [Setting up Visual Studio Code][1]

## setting

* [How to execute Python code from within Visual Studio Code][2]
* 自动文件编码: `files.autoGuessEncoding=true`[这里][3]
* 显示全部符号包括空格: `"editor.renderWhitespace": "all",`
* 设置vscode使用的python环境[这里][18],vscode默认使用`pyhton3 -m venv env`

## shortcut

* 查看全部快捷键`ctrl + shift + p`输入`shortcuts`

### 通用快捷键

* 分割垂直分割窗口： `ctrl + \`
  * 切换不同的editor
* 分割窗口切换水平\垂直分割： `alter + shift + 1` 或者鼠标 `view` -> `toggle editor`
* 比较文件
  * `ctrl + shift + p` 输入 `file compare active file with (.../clipboard/saved)`
* 选中内容`command + D`查看文件中其他的重复值(变量)
* 切换文件的Change Language Mode: `command + k`然后单击`m`，相关连接[What is the shortcut for 'change language mode' in Visual Studio][19]

### 特定插件相关

#### json

* 格式化json: `command + ctrl + m`
* 最小化json: `command + ctrl + shift + m`

#### python

* 排列Python的import命令投入额： `ctrl + shift + p` 输入 `psim`

## extensions

常用插件推荐

* [beautify][5]
* [c/c++][6]
* [docker][9]
* [gitlens][7]
* [json tools][14]
* [markdown all in one][12]
* [markdownlint][15]
* [One Dark Pro][10]
* [partial diff][16]
* [python][4]
* [trailing spaces][17]
* [vscode-icons][8]
* [xml tools][13]
* [yaml][11]

---

[1]: https://code.visualstudio.com/docs/setup/setup-overview
[2]: https://stackoverflow.com/a/34975137/7152658
[3]: https://www.zhihu.com/question/34415763
[4]: https://marketplace.visualstudio.com/items?itemName=ms-python.python
[5]: https://marketplace.visualstudio.com/items?itemName=HookyQR.beautify
[6]: https://marketplace.visualstudio.com/items?itemName=ms-vscode.cpptools
[7]: https://marketplace.visualstudio.com/items?itemName=eamodio.gitlens
[8]: https://marketplace.visualstudio.com/items?itemName=vscode-icons-team.vscode-icons
[9]: https://marketplace.visualstudio.com/items?itemName=PeterJausovec.vscode-docker
[10]: https://marketplace.visualstudio.com/items?itemName=zhuangtongfa.Material-theme
[11]: https://marketplace.visualstudio.com/items?itemName=redhat.vscode-yaml
[12]: https://marketplace.visualstudio.com/items?itemName=yzhang.markdown-all-in-one
[13]: https://marketplace.visualstudio.com/items?itemName=DotJoshJohnson.xml
[14]: https://marketplace.visualstudio.com/items?itemName=eriklynd.json-tools
[15]: https://marketplace.visualstudio.com/items?itemName=DavidAnson.vscode-markdownlint
[16]: https://marketplace.visualstudio.com/items?itemName=ryu1kn.partial-diff
[17]: https://marketplace.visualstudio.com/items?itemName=shardulm94.trailing-spaces
[18]: https://github.com/Microsoft/vscode-python/issues/2470
[19]: https://stackoverflow.com/a/49060014/7152658
