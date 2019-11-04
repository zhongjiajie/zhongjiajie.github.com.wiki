# HTTP-请求

## web初识

### url的组成

url(uniform resource locator)是统一资源定位系统的简称,url的组成分为:`schema://host:port/path?query-string#anchor`

* schema: 代表访问的协议
* host: 
* port: 
* path: 
* query-string: 
* anchor: 

### web服务器 应用服务器 应用服务框架

* web服务器: 处理http/https请求, 响应静态文件, 常见的有Apache, Nginx, IIS
* 应用服务器: 处理业务逻辑的服务器, 不能直接通过web服务器处理, 常见的有uwsgi, tomcat
* 应用服务框架: 某种语言封装了常用的web功能的框架, 如python中的falsk,Django, Java中的spring boot和SSH

## http和https的区别

* https是在http的基础上增加了加密的情况
* 默认端口号
  * http: 80
  * https: 443

## POST方法数据的提交方式

常见的是四种提交方式`application/x-www-form-urlencoded` `multipart/form-data` `application/json` `text/xml`

* `application/x-www-form-urlencoded`: 浏览器的原生 \<form\> 表单,如果不设置 enctype 属性,那么最终就会以 application/x-www-form-urlencoded 方式提交数据；其次,提交的数据按照 key1=val1&key2=val2 的方式进行编码,key 和 val 都进行了 URL 转码

  ```sh
  POST http://www.example.com HTTP/1.1
  Content-Type: application/x-www-form-urlencoded;charset=utf-8

  title=test&sub%5B%5D=1&sub%5B%5D=2&sub%5B%5D=3
  ```

* `multipart/form-data`: 让 \<form\> 表单的 enctype 等于 multipart/form-data.生成了一个 boundary 用于分割不同的字段,为了避免与正文内容重复,boundary 很长很复杂.然后 Content-Type 里指明了数据是以 multipart/form-data 来编码,本次请求的 boundary 是什么内容.消息主体里按照字段个数又分为多个结构类似的部分,每部分都是以 --boundary 开始,紧接着是内容描述信息,然后是回车,最后是字段具体内容（文本或二进制）

  ```sh
  POST http://www.example.com HTTP/1.1
  Content-Type:multipart/form-data; boundary=----WebKitFormBoundaryrGKCBY7qhFd3TrwA

  ------WebKitFormBoundaryrGKCBY7qhFd3TrwA
  Content-Disposition: form-data; name="text"

  title
  ------WebKitFormBoundaryrGKCBY7qhFd3TrwA
  Content-Disposition: form-data; name="file"; filename="chrome.png"
  Content-Type: image/png

  PNG ... content of chrome.png ...
  ------WebKitFormBoundaryrGKCBY7qhFd3TrwA--
  ```

* `application/json`:告诉服务端消息主体是序列化后的 JSON 字符串

  ```sh
  POST http://www.example.com HTTP/1.1
  Content-Type: application/json;charset=utf-8

  {"title":"test","sub":[1,2,3]}
  ```

* `text/xml`: XML-RPC（XML Remote Procedure Call）.它是一种使用 HTTP 作为传输协议,XML 作为编码方式的远程调用规范.但是XML结构还是过于臃肿,一般场景用 JSON 会更灵活方便

  ```sh
  POST http://www.example.com HTTP/1.1
  Content-Type: text/xml

  <?xml version="1.0"?>
  <methodCall>
      <methodName>examples.getStateName</methodName>
      <params>
          <param>
              <value><i4>41</i4></value>
          </param>
      </params>
  </methodCall>
  ```