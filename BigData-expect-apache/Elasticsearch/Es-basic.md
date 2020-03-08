# Es-basic

* [从诗词大会飞花令到elasticsearch原理解析][1]
* [什么是倒排索引][2]

## search

* 聚合多组数据的时候可以在同一个aggs下面

  ```json
  POST index/_search
  {
      "aggs": {
          "agg_terms": {
              "terms": {
                  "field": "field_one"
              }
          },
          "agg_sum": {
              "sum": {
                  "field": "field_two"
              }
          }
      }
  }
  ```

## mapping

* 在mapping中加入aliases

  ```json
  PUT index_name
  {
    "settings" : {
        "number_of_shards": 3,
        "number_of_replicas": 2
    },
    "mapping": {
        "_doc": {
            "properties": {
                "field": {
                    "type": "text"
                },
                "field": {
                    "type": "keyword"
                }
            }
        }
    },
    "aliases" : {
        "my_alias1" : {},
        "my_alias2" : {}
    }
  }
  ```

## DSL

### aggregation

#### filters aggregation

filters aggregation可以实现对类似条件的多次聚合[filters aggregation][3]

---

[1]: https://mp.weixin.qq.com/s?__biz=MzIzMTE1ODkyNQ==&mid=2649411618&idx=1&sn=8f7fe7e4635a0336726adc26e7c41000&chksm=f0b615c0c7c19cd61710ed3ac8d3299c77c4eff97fda281ae9cb5f110d22b81454068a4d5a53&mpshare=1&scene=1&srcid=#rd
[2]: https://www.cnblogs.com/zlslch/p/6440114.html
[3]: https://www.elastic.co/guide/en/elasticsearch/reference/current/search-aggregations-bucket-filters-aggregation.html
