# Postman

## 使用技巧

### 分层保存对应的请求

postman可以将系统常见的请求,通过`new collections` `add folder` `add requests`等操作,按照一定的分层统一保存起来

### 将url/domain以变量的形式保存

一般系统有开发环境和生产环境,除了`url/domain`有区别之外别的都没有区别,这种情况下我们可以通过`右上角manage environments->add`增加对应的环境变量,然后切换对应的环境变量就能访问对应的资源

### 为requests添加描述

部分requests可能需要添加更多的信息.点击都应的requests进入对应requests的主页面,`点击requests的title -> add a description`即可添加描述(description support markdown)

## FAQ

### Postman pretty 结果的排序和服务端返回的不一样

Postman対结果使用了`pretty`导致显示结果和服务端返回的不一样. postman请求的result如果使用`pretty`就会通过`JSON.parse`进行格式化,可能导致返回值的格式化后排序结果改变[postman-ISSUE-1959][1]

### 如何post json数据

postman使用post json请求时不能直写请求,要选择`Body->raw->JSON(application/json)`然后将参数以json的格式写进里面

---

[1]: https://github.com/postmanlabs/postman-app-support/issues/1959
