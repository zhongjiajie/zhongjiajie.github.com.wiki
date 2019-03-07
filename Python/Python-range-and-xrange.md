# Python range and xrange

本文主要比较了Python3的`range`和Python2的`xrange`功能.

其中Python2的`range`和`xrange`功能可以简单理解成`range`返回的是list对象,而`xrange`返回的是可迭代对象, `xrange`比`range`更加节省资源, 对较大的需求更加友好.

## py3的`range`和py2的`xrange`对比

* [Python3的range比Python2的xrange功能更强大][1]
  * 相似性:
    * 都是惰性的
    * 都有描述性字符串形式
    * 都是一个迭代器
    * 都可以指定起点终点步长
    * 都支持`len`方法
    * 支持正序倒序索引
    * 都被视为序列`from collections import Sequence`类型
  * 不相似:
    * `range`支持相等性检验,实质是比较range对象的`start stop step`三个属性是否一致; `xrange`的`==`默认进行一致性检验,实质是检验对象`id`是否一致
    * 切片: `range`支持切片, `xrange`不支持切片
    * 包含性检验: `range`和`xrange`都支持但是实现原理不一样, range对象实现了`__contains__`方法但是xrange没有, xrange包含项检验默认检验元素是否在`list`里面, range则是判断`(x - range.start) / range.step`是否整除
    * range有`start stop step`三个属性: 要得到两者在数轴相反方向的镜像, range`n=range(5, 20); range(-n.start, -n.stop, -n.step)`; xrange要`n=xrange(5, 20); xrange(-n[0], -n[-1]+1, n[1]-n[0])`
    * range可以接受更大的数: `range(10 ** 19)`不会报错但是`xrange(10 ** 19)`会报错

## Ref

* [Python3的range比Python2的xrange功能更强大][1]

[1]: https://mp.weixin.qq.com/s?__biz=MjM5NzU0MzU0Nw==&mid=2651377619&idx=1&sn=be5a1f0f2e2f16d92e6c4ac538cbe134&chksm=bd2404c78a538dd1485e97fd1b849c997e776381f46f951350c84e90a2f62d1f0c0e2c30bfaa&mpshare=1&scene=1&srcid=0227vVHXNX5HvqxrdPuF0PBY#rd