# Java基础

## 基础

* 查看变量的类型`variable.getClass().getName()`
* `Hashmap.get("key")`对应的值是`Integer`类型但是对他进行**相加**操作的时候显示`operator + cannot be applied to int java.lang.Object`,要通过`(Integer)Hashmap.get("key")`将Object类型转化为Integer类型
* i++和++i的区别
  * `int i=1, a=0`;
  * i++ 先运算在赋值,例如 a=i++,先运算a=i,后运算i=i+1,所以结果是a==1
  * ++i 先赋值在运算,例如 a=++i,先运算i=i+1,后运算a=i,所以结果是a==2

## 运算符

* 三目运算符:`表达式1?表达式2:表达式3;`当表达式1为真的时候执行表达式2,否则执行表达式3
* 相除向下取整:`/`将商向下取整`int a = 11, b = 3; int c = a / b;`
* 取余运算:`%`获得两个数相除的余数

## 基本数据结构

### 类型转换

* 字符串转整形: `String myString = "1234"; int foo = Integer.parseInt(myString);`
* 整形转字符串:
  * 如果原类型是Integer: `Integer value = 19000101; value.toString();`
  * 如果原类型是int: `int value = 19000101; Integer.toString(value);` 或者 `int value = 19000101; String.valueOf(value)` 其中String.valueOf调用的也是Integer.toString方法
  * 最传统的方式: `int i = 3; String s = "" + 3;`的转换方式,其实是相当于生成一个StringBuilder进行的操作`StringBuilder sb = new StringBuilder(); sb.append(""); sb.append(i); String strI = sb.toString();`
* String转Long: `Long.parseLong("0", 10);`,参数一是字符串,参数二是字符串的进制,如16进制`Long.parseLong("-FF", 16)`

### 数组

数组声明的方式是`int[] intArray = new int[] {1,2,3,4};`打印的时候会出现类似`[I@610455d6`这样的形式,是因为java的内部存储是这样的,如果想要变成正常的形式`Arrays.toString(intArray);`

### 对象

* 判断对象是否为空 [How to check if object is null or not except == null][9]

```java
import java.util.Objects;
Objects.isNull(o)
```

### 容器相关

```sh
# 各个基本容器的继承关系
Collection
|--List
  |--LinkedList
  |--ArrayList
  |--Vector
    |--Stack
|--Set
  |--HashSet

# ----------

Map
|--Hashtable
|--HashMap
|--WeakHashMap
```

* java.util.Collection 下面的通用方法

| 方法 | 描述 |
| ----- | ----- |
| `Boolean add(Object o)` | 向集合中添加一个对象的引用 |
| `Boolean remove(Object o)` | 从集合中删除一个对象的引用 |
| `Void clear()` | 删除集合中的所有对象，即不再持有这些对象的引用 |
| `Boolean contains(Object o)` | 判断在集合中是否持有特定对象的引用 |
| `Int size()` | 返回集合中元素的数目 |
| `Boolean isEmpty()` | 判断集合是否为空 |
| `Iterator iterator()` | 返回一个Iterator对象，可用它来遍历集合中的元素 |
| `Boolean retainAll(Collection<?> c)` | 保留集合中的指定内容 |
| `Object[] toArray()` | 返回一个数组，该数组包含集合中的所有元素 |
| `Boolean equals(Object o)` | 对象比较 |
| `Int hashCode()` | 返回hash码 |

#### list Set Map 区别及适用场景

* List Set 都是继承自Collection接口,Map则不是
* List特点：元素有放入顺序,元素可重复.Set特点：元素无放入顺序,元素不可重复,重复元素会覆盖掉,(注意：元素虽然无放入顺序,但是元素在set中的位置是有该元素的HashCode决定的,其位置其实是固定的,加入Set的Object必须定义equals()方法)
* 另外list支持for循环,也就是通过下标来遍历,也可以用迭代器,但是set只能用迭代,因为他无序,无法用下标来取得想要的值.
* set和List对比：
  * set：检索元素效率低下,删除和插入效率高,插入和删除不会引起元素位置改变.
  * List：和数组类似,List可以动态增长,查找元素效率高,插入删除元素效率低,因为会引起其他元素位置改变.
* map适合储存键值对的数据
* 线程安全集合类与非线程安全集合类
  * LinkedList、ArrayList、HashSet是非线程安全的,Vector是线程安全的
  * HashMap是非线程安全的,HashTable是线程安全的
  * StringBuilder是非线程安全的,StringBuffer是线程安全的

* `Collections.synchronizedMap`: 获取一个线程安全的集合 实现了Map接口 实际上操作的还是我们传入的HashMap实例

#### Map类

* `HashMap`: 实现了`Map`接口,底层用Hash算法存储数据,储存的是键值对的结构.声明一般方法是`Map<String, String> testMap = new HashMap<String, String>();`,常用方法是`put get remove keySet values`
* `LinkedHashMap`: 实现了`Map`接口,会按照元素插入的顺序进行排序,大部分情况下都会比`TreeMap`快.但是有几个点需要注意的:
  * It contains onlyunique elements.
  * A LinkedHashMap contains values based on the key
  * It may have one null key and multiple null values
  * It is same as HashMap instead maintains insertion order
* 如何声明静态的Map类型[How can I initialise a static Map][7]:需要使用常量时候很有用

```java
public class Test {
    private static final Map<Integer, String> myMap;
    static {
        Map<Integer, String> aMap = ....;
        aMap.put(1, "one");
        aMap.put(2, "two");
        myMap = Collections.unmodifiableMap(aMap);
    }
}
```

* map通过get获取key对应的value时,想要key不存在就返回默认的值`map.getOrDefault(key, defaultValues)`[oracle javase map getOrDefault][15]
* map保持插入时的顺序: 使用`LinkedHashMap`而非`HashMap`,另一个可以实现一定排序的类是`TreeMap`但是他是通过`Comparator以及natural Comparable`的内在关系来维持元素的排序的
  * Since it doesn't have to keep the elements sorted, LinkedHashMap should be faster for most cases;  TreeMap has O(log n) performance for containsKey, get, put, and remove, according to the Javadocs, while LinkedHashMap is O(1) for each.
* 从旧map中复制值生成一个新的map`myobjectListB = new HashMap<Integer,myObject>(myobjectListA);`

#### Set类

* `HashSet`: 实现了`Set`接口,底层用的是Hash算法存储数据.而且HashSet内部有HashMap类型的成员变量,方法也调用了HashMap的方法,存储的时候只不过值为null

#### List类

* 通用的方法是`add get remove`
* `ArrayList`: 实现了List接口,底层使用的是**数组**,存储空间上是相邻的,所以**查询**起来会很方便,查询效率也会比LinkedList要高,除了List通用方法外的常用方法是`size isEmpty set next`
* `LinkedList`: 实现了List接口,底层使用的是使用**双向链表**,存储的数据在空间上很可能不相邻,但是他们都有一个引用连在一起,所以**增删**起来会很方便,除了List通用方法外的常用的方法有`insert`,这些方法可以使得其变成堆栈(**stack**)，队列(**queue**)或双向队列(**deque**)
* `Vector`: 与ArrayList十分相似,区别就是就是vector是一种线程安全类,它的方法都带有`Synchronized`关键字,实际中很少用到.如果遇到多线程的问题,java提供了一个Collections工具类,可以把ArrayList转换成线程安全的类

```java
// 遍历List的方法
List<String> list = new ArrayList<String>();
for(int i = 0; i < list.size(); i++)
    System.out.print(list.get(i) + " ");

for(String s: list)
    System.out.print(s + " ");

//使用 iterator 列出所有元素
Iterator iterator = list.iterator();
while(iterator.hasNext())
    System.out.print(iterator.next() + " ");
```

* List对两个对象做减法,得到只在list1出现不在list2出现的元素: `list1.removeAll(list2);`
* 找到只在list1中出现不在list2中出现的唯一对象: `Set<Date> ad = new HashSet<Date>(a); Set<Date> bd = new HashSet<Date>(b); ad.removeAll(bd);`,其实简化版可以不创建bd对象,直接`Set<Date> ad = new HashSet<Date>(a); ad.removeAll(bd);`

### Integer

* int的包装类是Integer
* 将int类型转成二进制类型`Integer.toBinaryString(9)`
* `<< >> <<<`左移运算符 右移运算符 无符号右移,移动的方式是将`int`转成二进制类型,然后在二进制的基础上进行增加或者删除一位数,两者的转换关系如下`num<<n -> num*2^n num>>n -> num/2^n`
* 判断int对象是否相等别直接用`==`,应该用`equals`,最好直接用`import java.utils.Objects; Object.equals(v1, v2);`
* [java类似python的range(int start, int end)方法][13]:

  ```java
  IntStream.range(0, 10).forEach(n -> {System.out.println(n);});
  // or
  IntStream.range(0, 10).forEach(System.out::println);
  ```

* int不会为空,所以`int a = 1; if (Objects.isNull(a))`是错误的,因为int没有被初始化的时候可能是0但是不回为空,但是Integer可以为空
* `compareTo`方法对整形进行比较

   ```java
   1.compareTo(0) (return: 1)
   1.compareTo(1) (return: 0)
   0.comapreTo(1) (return:-1)
   ```

### String

* `String.charAt(index)`对String类型的索引返回的是一个`Character`类型`String s = "hahaha"; Character s1 = s.charAt(0)`.而`String.indexOf("s")`返回的是s所在String的索引,返回的是Integer类型
* 切割字符串并索引切割后的结果

```java
String string = "004-034556";
String[] parts = string.split("-");
String part1 = parts[0];     // 004
String part2 = parts[1];     // 034556
```

* 判断字符串是否为空

```java
// 原始的方法
null == s || "".equals(s)
// 直接调用的方法
import org.apache.commons.lang.StringUtils;
StringUtils.isEmpty(pkId)
```

* 格式化字符串

```java
String s = "hello %s!";
s = String.format(s, "world");
```

* 字符串实现sql的pad功能
  * [org.apache.commons.lang.StringUtils.leftPad][16]

```java
//String.format方法
// 如果替换前的是字符串类型
String.format("%10s", "foo").replace(' ', '*'); // *******foo
String.format("%-10s", "bar").replace(' ', '*'); // bar*******
// 如果替换前的是数字类型
int i = 10
String.format("%010d", i);

// 最通用的方式 StringUtils.leftPad StringUtils.rightPad
import org.apache.commons.lang.StringUtils;
StringUtils.leftPad(String str, int size);
// StringUtils.leftPad("bat", 5)  = "  bat"
// StringUtils.leftPad("bat", 1)  = "bat"
StringUtils.leftPad(String str, int size, char padChar)
// StringUtils.leftPad("bat", 5, 'z')  = "zzbat"
// StringUtils.leftPad("bat", 1, 'z')  = "bat"
```

* 隐藏敏感信息如密码等

```java
// 与 字符串实现sql的pad功能 的实现方式类似
String password = "secret123";
String padded = String.format("%" + password.length() + "s", "").replace(' ', '*');
```

* Find second index of a character in a string: `int secondIndex = a.indexOf('{', a.indexOf('{')+1);`

#### String、StringBuilder、StringBuffer区别

* [String、StringBuilder、StringBuffer 用法比较][2]
  * String、StringBuilder、StringBuffer都在 java/lang/ 目录下
    * String 字符串常量
    * StringBuffer 字符串变量（线程安全）
    * StringBuilder 字符串变量（非线程安全,JDK 5.0(1.5.0) 后支持）
* `String`: 简要的说, String 类型和 StringBuffer 类型的主要性能区别其实在于 String 是不可变的对象, 因此在每次对 String 类型进行改变的时候其实都等同于生成了一个新的 String 对象,然后将指针指向新的 String 对象,所以经常改变内容的字符串最好不要用 String ,因为每次生成对象都会对系统性能产生影响,特别当内存中无引用对象多了以后,JVM 的 GC 就会开始工作,那速度是一定会相当慢的.
* `StringBuffer`: StringBuffer 每次对对象本身进行操作,而不是生成新的对象,再改变对象引用.所以在一般情况下我们推荐使用 StringBuffer,特别是字符串对象经常改变的情况下.主要操作是 append 和 insert 方法.常用的方法有`append appendFormat insert remove replace`
* `StringBuilder`: java.lang.StringBuilder一个可变的字符序列是5.0新增的.此类提供一个与 StringBuffer 兼容的 API,但不同步.该类被设计用作 StringBuffer 的一个简易替换,用在字符串缓冲区被单个线程使用的时候（这种情况很普遍）.如果可能,建议优先采用该类,因为在大多数实现中,它比 StringBuffer 要快.两者的方法基本相同.
* StringBuffer 和 StringBuilder 都继承于 AbstractStringBuilder 父类,实现了java.io.Serializable, CharSequence.在大部分情况下,三者的效率如下:`StringBuilde > StringBuffer > String`

```java
// StringBuffer 比 String 快,应该是第一句比第二句慢,事实上却是第一句快
String S1 = "This is only a” + " simple" + " test”;  // 这个在JVM来说等同于 String S1 = "This is only a simple test";
StringBuffer Sb = new StringBuilder("This is only a").append(" simple”).append(" test");
```

## 文件

* 获取文件的扩展名[How do I get the file extension of a file in Java][11]

  ```java
  // 一般文件 如 archive.tar.gz
  String extension = "";
  int i = fileName.lastIndexOf('.');
  // 保证没有扩展名的文件不会报错
  if (i > 0) {
      extension = fileName.substring(i + 1);
  }

  // 特殊文件 如 /path/to.a/file
  String extension = "";
  int i = fileName.lastIndexOf('.');
  int p = Math.max(fileName.lastIndexOf('/'), fileName.lastIndexOf('\\'));
  if (i > p) {
      extension = fileName.substring(i + 1);
  }
  ```

## 时间

### Date

* 获取当前时间的各个形式

```java
import java.sql.Timestamp;
import java.text.SimpleDateFormat;
import java.util.Date;

Date date1 = new Date();  // 这个就能获取当前的时间
SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");  // 将Date类型转化成相应的字符串类型
String str = sdf.format(date1);    // Date转换动作
Timestamp timestamp = Timestamp.valueOf(str);     // str转换成Timestamp
System.out.println(date1);
```

* 通过年月日字段得到时间

```java
import java.util.GregorianCalendar;
import java.util.Date;
import java.util.Calendar;
// 获取 Date 类型
Date date = new GregorianCalendar(year, month, day).getTime();  // java8
// 获取 alendar 类型
Calendar c = Calendar.getInstance();
c.set(year, month - 1, day, 0, 0);
```

* 比较两个日期是不是在两个时间之内

```java
Date todayDate = new Date();
if(todayDate.after(historyDate) && todayDate.before(futureDate)) {
    // In between
}
```

### Calendar

* 获取一年有多少周

```java
import java.util.Calendar;
int totalNumberOfWeeks = Calendar.getInstance().getActualMaximum(Calendar.WEEK_OF_YEAR);
```

* 获取当前年月日周

```java
import java.util.Calendar;
Calendar.getInstance().get(Calendar.YEAR);  // 当前年份
Calendar.getInstance().get(Calendar.MONTH) + 1;  // 当前月份 index 从 0 开始
Calendar.getInstance().get(Calendar.DAY_OF_MONTH);  // 当前日期
Calendar.getInstance().get(Calendar.HOUR_OF_DAY);  // 当前小时
```

* 获取指定年份和月份的天数

```java
import java.utils.Calendar;
import java.utils.GregorianCalendar;
Calendar calendar = new GregorianCalendar(2000, Calendar.FEBRUARY, 1));
int daysInMonth = calendar.getActualMaximum(Calendar.DAY_OF_MONTH); // 29
```

* Calendar 转成相应的 date

```java
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;

SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
Calendar cal = Calendar.getInstance();
Date date = cal.getTime();
sdf.format(date);
```

## 枚举

枚举类型是Java 5中新增特性的一部分,它是一种特殊的数据类型,之所以特殊是因为它既是一种类(class)类型却又比类类型多了些特殊的约束,但是这些约束的存在也造就了枚举类型的简洁性、安全性以及便捷性

```java
//定义枚举类型
public enum Day {
    MONDAY, TUESDAY, WEDNESDAY,
    THURSDAY, FRIDAY, SATURDAY, SUNDAY
}

public class EnumDemo {
    public static void main(String[] args){
        //直接引用
        Day day =Day.MONDAY;
    }
}
```

## 异常

* throw, throws, try和catch
  * throw: 应用在方法体中，用于抛出异常。当方法在执行过程中遇到异常情况时，将异常信息封装为异常对象，然后向调用方法对象throw
  * throws: 应用在方法的声明中，表示该方法可能会抛出的异常，允许throws后面跟着多个异常类型
  * try和catch: 应用在代码块中,当部分代码可能存在异常时使用,将肯能存在异常的代码放在try代码块中,在catch只处理已知且可能出现的异常
    > 正确的个人理解是，不要无意义的乱用try,catch，不能让这个来作为业务的一部分，除非有些情况下它的确可以，比如判断输入的字符串是不是可以转化为int，如果不可以，则赋值0，因为这是业务上需要的，但如果业务不允许赋值0，那么你就应该将异常抛出，而不是自作主张的catch，反正这个是一个需要把握的问题，一般情况下，应当将异常层层抛出，由**最外层**来决定如何处理异常
    > 其实很简单，过程不可控的时候，如网络通信，中间网络是否稳定是软件所无法控制的，可以try。如本地操作数据库或者文件，都是可控的，不要用try
    > [关于Try，Catch的正确用法][13]8楼写得很好,用了try catch但是没有对异常进行处理,只是单纯抛出异常会导致异常的`StackTrace`信息混乱,所以如果对异常不处理一般不catch异常,如果在mvc的controller层做日志记录,可以`catch (Exception e) {log.error("接口调用异常"); throw;};`
* `IllegalArgumentException`: 参数为空(确保参数的值不为空)[IllegalArgumentException or NullPointerException for a null parameter][12]
* `NullPointerException`: 参数为空(正在使用一个空的变量)

## 返回值

* 不要在程序中返回null值,如果对象为空就返回一个空的对象

  ```java
  import java.util.Collections;
  public List<AppCommentModel> getAppComments(Integer page, Integer size, String appId) {
      if (null == appId || "".equals(appId)) {
          // 应该返回一个空列表而非null
          return Collections.emptyList();
      }
  ```

## 流程

* java推荐用`foreach(for (Object o : List))`替代`for (int i = 1; i < 8; ++i)`这样的形式

## 函数

* 如果函数返回值是一个新建对象的时候,要用`new`关键字声明一个对象`return new int[] {1,2,3};`
* 如果像`leetcode`那样在`if`条件中有函数的返回值的话,for循环结束后再返回一个null值

### 为java的函数设置默认值

* [is it possible to declare default argument in java in string](https://stackoverflow.com/a/23093356/7152658)

可以通过`overload`的方式限制参数的个数,从而实现默认值

```java
public void test() {
    test("exampleText");
}
public void test(String name) {
    // what actully do here
}
```

## java bean

* 什么是JavaBean[What is a JavaBean exactly][8]
  * A JavaBean is just a standard
    * All properties private (use getters/setters)
    * A public no-argument constructor
    * Implements Serializable
  It's just a convention. Lots of libraries depend on it though.With respect to Serializable, from the API documentation

## java.sql

* Connection: 数据库链接对象
* SQLException: 数据库异常
* DriverManager: DriverManager.getConnection获取真正的数据库链接
* PreparedStatement: 准备执行sql的对象
* ResultSet: 储存`Connection.PreparedStatement.executeQuery`运行的结果

## 其他基础

* java中的`@Override`是什么意思
  * 是Java5的元数据,自动加上去的一个标志,告诉你说下面这个方法是从父类/接口 继承过来的,重写了一次
  * 可以当注释用,方便阅读
  * 编译器可以给你验证@Override下面的方法名是否是你父类中所有的,如果没有则报错
  * 比如你如果没写@Override而你下面的方法名又写错了,这时你的编译器是可以通过的(它以为这个方法是你的子类中自己增加的方法)
* `class_name.class`: 获取class_name的这个类的类名,返回值等同于`object.getClass()`,但是class_name对应的是类名,object对应的是实例名
* 命令行编译java代码`javac class.java; java class`

## FAQ

* `java -version`报错: [Could not determine current working directory][1]: 原来Terminal所在的文件夹被删除了,`cd`到别文件夹就可以解决了

## Tip

`java -cp $CLASSPATH` `-cp`参数后面是类路径,是指定给解释器到哪里找到你的.class文件

## Ref

* [java类似python的range(int start, int end)方法][14]
* [How can I pad a String in Java][17]

[1]: http://blog.csdn.net/bettarwang/article/details/41930949
[2]: https://blog.csdn.net/ithomer/article/details/7669843
[7]: https://stackoverflow.com/a/507658/7152658
[8]: https://stackoverflow.com/a/3295517/7152658
[9]: https://stackoverflow.com/a/25642884/7152658
[10]: https://blog.csdn.net/qq_27093465/article/details/69372028
[11]: https://stackoverflow.com/a/3571239/7152658
[12]: https://stackoverflow.com/a/3886/7152658
[13]: https://bbs.csdn.net/topics/391053664?page=1
[14]: https://stackoverflow.com/a/22903362/7152658
[15]: https://docs.oracle.com/javase/8/docs/api/java/util/Map.html#getOrDefault-java.lang.Object-V-
[16]: https://commons.apache.org/proper/commons-lang/javadocs/api-2.6/org/apache/commons/lang/StringUtils.html#leftPad(java.lang.String,%20int)
[17]: https://stackoverflow.com/questions/388461/how-can-i-pad-a-string-in-java
[19]: https://stackoverflow.com/a/14637761/7152658