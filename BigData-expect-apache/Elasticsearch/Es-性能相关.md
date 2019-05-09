# Es-性能相关

## 综述

* [Doc-howto-tune-for-search-speed][1]: 官网综述

## 查询语句的选择

* `must`和`filter`的区别: [Doc-query-dsl-bool-query][2][Doc-query-filter-context][3]: must 和 filter 都是一定要匹配中 documents ,但是 filter 会忽略 score 且会优先缓存

## FAQ

* 要设计一键搜功能,有部分字段是在结构化字段,部分是在文本字段中,可以使用`copy_to`[这里][4]将两个值复制到另一个字段并用`copy_to`字段搜索

---

[1]: https://www.elastic.co/guide/en/elasticsearch/reference/current/tune-for-search-speed.html
[2]: https://www.elastic.co/guide/en/elasticsearch/reference/current/query-dsl-bool-query.html
[3]: https://www.elastic.co/guide/en/elasticsearch/reference/current/query-filter-context.html
[4]: https://www.elastic.co/guide/en/elasticsearch/reference/current/copy-to.html
