# Github page相关

## Hexo

* [Hexo官方文档][1]
* [Hexo-theme-NexT官方介绍][2]
* [手把手教你使用Hexo Github Pages搭建个人独立博客][3]： 搭建博客遇到的坑及相应的解决办法
* [阅读次数统计][4]： 使用了leancloud
  * 使用[hexo-leancloud-counter-security][19]修复安全漏洞,统计数量时,会出现`Counter not initialized! See more at console err msg`提示,详见这个[issue][20]因为该插件需要deploy才能在leancloud数据库中新建记录,所以新的文章要先部署.
  * 如果一篇文章已经同步到了leancloud数据库中,再次`hexo d`的时候就不会再新建,因为他会在本地生成一个`<<blog directory>>/source/leancloud.memo`文件用于记录数据库中有的文章,所以想要重复部署或者其他的就要删除`leancloud.memo`这个文件
  * hexo-leancloud-counter-security的模式实际上是做了限制:限制了新建记录的用户;限制了每次增加的次数;限定了只能在绑定的域名发起的请求改变数据
    * 如果有要手动增加的阅读次数,需要先将`云引擎->部署`中的生产脚本删除掉或者设置内容为空
* [Hexo添加畅言][5]： 使用搜狐畅言
* [Hexo博客图片][6]
* [hexo博客安装RSS插件][7]： hexo配置和主题配置都要有
* [Hexo博客添加站内搜索][8]： 站内搜索、sitemap、RSS
* SEO优化
  * [Hexo Seo优化让你的博客在google搜索排名第一][9]
  * [让Baidu和Google收录Hexo博客][10]
* 搜索框
  * [Hexo-local search][11]： hexo github issue
  * [hexo遇到搜索问题小记][12]： search失败原因及详细教程
* [如何不处理source目录下某个子目录的所有文件，仅仅是将其copy到public目录中对应目录][13]
* [在博客上写LaTex数学公式][16]

## Jekyll

* [利用github-pages建立个人博客][18]

## 比较好的博客模板

[wuchong][14]
[浮生志][15]

## FAQ

* 文章内容中有jinja2模板会导致Hexo渲染错误,只要将jinjia2的内容放在`{% raw %} {% endraw %}`就能解决, 如果`{% raw %} some_command.sh {{ execution_date.replace(day=1) }} {% endraw %}`

## 个人github page相关备忘

### 博客环境恢复

```sh
# 安装 hexo
npm install hexo-cli -g
# 从 github clone 博客项目
git clone git@github.com:zhongjiajie/zhongjiajie.github.com.git
# 切换到源目录分支
cd zhongjiajie.github.com
git checkout source
# 安装hexo相关依赖
npm install
# 配置 hexo-next 主题 这个方法获取next最后的release版本
mkdir themes/next
curl -s https://api.github.com/repos/theme-next/hexo-theme-next/releases/latest | grep tarball_url | cut -d '"' -f 4 | wget -i - -O- | tar -zx -C themes/next --strip-components=1
# 查看hexo能否成功运行
hexo server
```

### 编写文章流程

```sh
# 创建一篇新的文章
hexo new "My New Post"
# 运行查看文章详情
hexo server
# 将文章内容生成静态文件
hexo generate
# 将文章部署到github page
hexo deploy
```

## Ref

* [Hexo 官网][1]
* [hexo主题theme-next官网][2]
* [手把手教你使用Hexo + Github Pages搭建个人独立博客][3]
* [阅读次数统计][4]
* [Hexo添加畅言][5]
* [Hexo博客图片][6]
* [hexo博客安装RSS插件][7]
* [Hexo博客添加站内搜索][8]
* [Hexo Seo优化让你的博客在google搜索排名第一][9]
* [让Baidu和Google收录Hexo博客][10]
* [Hexo-local search][11]
* [hexo遇到搜索问题小记][12]
* [如何不处理source目录下某个子目录的所有文件，仅仅是将其copy到public目录中对应目录][13]
* [在博客上写LaTex数学公式][16]
* [利用github-pages建立个人博客][18]
* [hexo-leancloud-counter-security][19]
* [hexo-leancloud-counter-ISSUE-Counter not initialized! See more at console err msg][20]

[1]: https://hexo.io/zh-cn/
[2]: http://theme-next.iissnan.com/
[3]: https://segmentfault.com/a/1190000004947261
[4]: https://notes.wanghao.work/2015-10-21-%E4%B8%BANexT%E4%B8%BB%E9%A2%98%E6%B7%BB%E5%8A%A0%E6%96%87%E7%AB%A0%E9%98%85%E8%AF%BB%E9%87%8F%E7%BB%9F%E8%AE%A1%E5%8A%9F%E8%83%BD.html#%E9%85%8D%E7%BD%AELeanCloud
[5]: http://www.shellsec.com/news/39578.html
[6]: https://www.jianshu.com/p/c2ba9533088a
[7]: http://blog.csdn.net/u011303443/article/details/52333695
[8]: https://www.ezlippi.com/blog/2017/02/hexo-search.html
[9]: http://www.jianshu.com/p/86557c34b671
[10]: http://www.franktly.com/2016/07/06/%E8%AE%A9Baidu%E5%92%8CGoogle%E6%94%B6%E5%BD%95Hexo%E5%8D%9A%E5%AE%A2/
[11]: https://github.com/iissnan/hexo-theme-next/pull/694
[12]: http://lanbos.win/2017/08/25/hexo/hexo_problem01/
[13]: https://github.com/hexojs/hexo/issues/1146
[14]: http://www.ezlippi.com
[15]: www.wuchong.me
[16]: http://wuchong.me/blog/2014/03/14/use-latex-in-blog/
[17]: http://www.fangr.tk/install-jekyll-locally
[18]: https://www.ezlippi.com/blog/2015/03/github-pages-blog.html
[19]: https://github.com/theme-next/hexo-leancloud-counter-security
[20]: https://github.com/theme-next/hexo-leancloud-counter-security/issues/5