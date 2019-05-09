# Es-basic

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