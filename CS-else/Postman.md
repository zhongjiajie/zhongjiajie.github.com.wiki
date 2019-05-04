# Postman

## postman

* postman可以将系统常见的请求按照一定的分层统一保存起来
* postman使用post json请求时不能直写请求,要选择`Body->raw->JSON(application/json)`然后将参数以json的格式写进里面

## FAQ

* 使用了`pretty`导致显示结果和服务端返回的不一样. postman请求的result如果使用`pretty`就会通过`JSON.parse`进行格式化,可能导致返回值的格式化后排序结果改变[postman-ISSUE-1959][1]

---

[1]: https://github.com/postmanlabs/postman-app-support/issues/1959