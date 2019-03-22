# HIVE-dml

## Join

[LanguageManual Joins][1]: 关于如何join及如果优化的手册

## 功能实现

### 正则表达式

* `where field rlike '^\\d+$'`: 判断字段field是否是全都是数字的形式
* `regexp_extract(field, '[0-9]*', 0)`: 正则提取连续的数字,[eg][2]

## FAQ

* hive中,大表与大表关联,关联的key发生数据倾斜,对关联的key作分桶,能提高3倍效率左右

---

[1]: https://cwiki.apache.org/confluence/display/Hive/LanguageManual+Joins
[2]: https://stackoverflow.com/a/14371890