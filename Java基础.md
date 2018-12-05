# Java基础

## 博客

* 部分通过feed追踪
* [智慧演绎,无处不在](https://blog.csdn.net/zhangerqing)

## JDK JRE 和 JVM 三者关系

* JDK: Java Development ToolKit
* JRE: Java Runtime Environment
* JVM: Java Virtual Machine

[[/img/java-jar-jvm-relationship.png|java-jar-jvm-relationship]]
[[java-jar-jvm-relationship2.png|java-jar-jvm-relationship2]]

## 基础

* 查看变量的类型`variable.getClass().getName()`
* `Hashmap.get("key")`对应的值是`Integer`类型但是对他进行**相加**操作的时候显示`operator + cannot be applied to int java.lang.Object`,要通过`(Integer)Hashmap.get("key")`将Object类型转化为Integer类型
* `i++和++i的区别`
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

```shell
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

## 日志

主要使用的日志框架有`Log4j`,`LogBack￼`,`Log4j2`等,但是根据<阿里巴巴Java开发手册>有一条强制的规范,就是*不应该直接使用日志系统(Log4j LogBack)的API,而应该使用日志框架SLF4J中的API,使用门面模式的日志框架,有利于日志的统一处理*

日志门面，是门面模式的一个典型的应用.门面模式（Facade Pattern），也称之为外观模式，其核心为：外部与一个子系统的通信必须通过一个统一的外观对象进行，使得子系统更易于使用.有一句计算机的说法是*计算机科学领域的任何问题都可以通过增加一个间接的中间层来解决。而门面模式就是对于这句话的典型实践*.几种日志框架都有自己单独的API，要使用对应的框架就要使用其对应的API，这就大大的增加应用程序代码对于日志框架的耦合性.日志门面的一个比较重要的好处——解耦.

### SLF4J￼

Java简易日志门面（Simple Logging Facade for Java，缩写SLF4J），是一套包装Logging 框架的界面程式，以外观模式实现。可以在软件部署的时候决定要使用的 Logging 框架，目前主要支援的有Java Logging API、Log4j及logback等框架。SLF4J其实只是一个门面服务而已，他并不是真正的日志框架，真正的日志的输出相关的实现还是要依赖Log4j、logback等日志框架的。

SLF4J与log4j的对比:

* Log4j 提供 TRACE, DEBUG, INFO, WARN, ERROR 及 FATAL 六种纪录等级，但是 SLF4J 认为 ERROR 与 FATAL 并没有实质上的差别，所以拿掉了 FATAL 等级，只剩下其他五种。
* 大部分人在程序里面会去写logger.error(exception),其实这个时候Log4j会去把这个exception tostring。真正的写法应该是logger(message.exception);而SLF4J就不会使得程序员犯这个错误。
* Log4j间接的在鼓励程序员使用string相加的写法（这种写法是有性能问题的），而SLF4J就不会有这个问题 ,你可以使用logger.error(“{} is+serviceid”,serviceid);
* 使用SLF4J可以方便的使用其提供的各种集体的实现的jar。（类似commons-logger）.从commons–logger和Log4j merge非常方便，SLF4J也提供了一个swing的tools来帮助大家完成这个merge。

## Maven

todo

## Gradle

### 依赖版本添加变量

注意`ext`要定义在`dependencies`里面,compile中使用到变量的地方要加双引号

```gradle
dependencies {
    ext {
        // have to use double quotes in variable field
        // junit
        junitVersion = '4.12'
        // hive udf
        hiveExecVersion = '2.3.4'
        calciteCoreVersion = '1.10.0'
        pentahoVersion = '5.1.5-jhyde'
    }
    // junit
    testCompile group: 'junit', name: 'junit', version: "$junitVersion"
    // hive udf
    compile group: 'org.apache.hive', name: 'hive-exec', version: "$hiveExecVersion"
    compile group: 'org.pentaho', name: 'pentaho-aggdesigner', version: "$pentahoVersion"
    compile group: 'org.apache.calcite', name: 'calcite-core', version: "$calciteCoreVersion"
}
```

### 将依赖下载到本地

通过在`build.gradle`中增加一个tasks完成这个操作

```gradle

```

### 设置编译的编码

```gradle
tasks.withType(JavaCompile) {
    options.encoding  = 'UTF-8'
}
```

## 相关提示

* java idea经常提示`local variable "xxxx" is redundant`原因是生成了不必要的变量,可能是声明了返回结果的类型[Local variable is redundant java][6]

## Spring Boot

Spring 是一个开源框架,是为了解决企业应用程序开发复杂性而创建的.框架的主要优势之一就是其**分层架构**,分层架构允许您选择使用哪一个组件,同时为 J2EE 应用程序开发提供集成的框架.Spring 一个轻量级的控制反转(IOC）和面向切面（AOP)的容器框架

Spring 是教科书级别的经典的东西.但是略显臃肿,顺应MicroServices的潮流,SpringBoot 应运而生.用来构建基于Spring框架的标准化的独立部署应用程序.Spring Boot的目的是提供一组工具,以便快速构建容易配置的 Spring 应用程序.Spring Boot的主要优点：

* 为所有Spring开发者更快的入门
* 开箱即用,提供各种默认配置来简化项目配置
* 内嵌式容器简化Web项目
* 没有冗余代码生成和XML配置的要求

> Spring Boot 使您能轻松地创建独立的、生产级的、基于 Spring 且能直接运行的应用程序.我们对 Spring 平台和第三方库有自己的看法,所以您从一开始只会遇到极少的麻烦.

几个主要的注解

* `@SpringBootApplication`: Sprnig Boot项目的核心注解,主要目的是开启自动配置.其实是结合了三个注解 `@Configuration`, `@EnableAutoConfiguration` 和 `@ComponentScan`
  * `@Configuration`: 相当于传统的xml配置文件,如果有些第三方库需要用到xml文件,建议仍然通过@Configuration类作为项目的配置主类,可以使用@ImportResource注解加载xml配置文件.
  * `@EnableAutoConfiguration`: Spring Boot自动配置(auto-configuration).尝试根据你添加的jar依赖自动配置你的Spring应用.例如,如果你的classpath下存在HSQLDB,并且你没有手动配置任何数据库连接beans,那么我们将自动配置一个内存型(in-memory)数据库.你可以将@EnableAutoConfiguration或者@SpringBootApplication注解添加到一个@Configuration类上来选择自动配置.如果发现应用了你不想要的特定自动配置类,你可以使@EnableAutoConfiguration注解的排除属性来禁用它们
  * `@ComponentScan`: 表示将该类自动发现(扫描)并注册为Bean,可以自动收集所有的Spring组件,包括@Configuration类.我们经常使用@ComponentScan注解搜索beans,并结合@Autowired注解导入.
* `@RestController`： 等价于`@Controller`+`@ResponseBody`的结合,使用这个注解的类里面的方法都以json格式输出.
  * `@Controller`： 用于定义控制器类,在spring项目中由控制器负责将用户发来的URL请求转发到对应的服务接口(service层)
  * `@ResponseBody`： 用该注解修饰的函数,会将结果直接填充到HTTP的响应体中,一般用于构建RESTful的api
* `@RequestMapping`： 配置url映射提供路由信息,负责URL到Controller中的具体函数的映射
* `@Import`: 用来导入其他配置类
* `@ImportResource`: 用来加载xml配置文件
* `@Bean`: 用@Bean标注方法等价于xml配置的bean
* `@Autowired`: 自动导入依赖的bean.主要是自动实例化spring boot的对象,写成`public Class object;`完成类似`public Class object = new Class()`的功能
* `@Service`: 一般用于修饰service层的组件
* `@Repository`: 使用@Repository注解可以确保DAO或者repositories提供异常转译,这个注解修饰的DAO或者repositories类会被`ComponetScan`
* `@Value`: 注入spring boot `application.properties`配置文件的属性值,实例代码：`@Value(value = “#{message}”); private String message`
* `@Mapper`:
* `@Param`: 传值给后面需要的参数实现的功能,例如mybatis中需要传值的sql语句
* `@Transactional`: 事务注释
* `@RequestParam`: 用于controller接收前端传进来的参数,进行查询条件或者翻页信息的传递.包含key=value这样的写法在请求url中
* `@RequestBody`: 用于controller接收前端传进来的参数,进行查询条件或者翻页信息的传递.需要把所有请求参数作为json解析,因此,不能包含key=value这样的写法在请求url中,所有的请求参数都是一个json.一般post方法用`@RequestBody`
* `@PathVariable`: 获取前端传进来的url的路径信息`@RequestMapping("/app/detail/{appId}");@PathVariable("appId")`
* `@RequestMethod`: 请求的方法 `GET POST PUT`
* `@ModelAttribute`: 将前端传进来的参数封装成一个java的对象
* `@Bean`: 把方法放到spring boot容器中进行管理.是一个方法级别的注解.注解上支持设置init-method,destroy-method,autowiring和name [Spring Bean基本概念][5]

  ```java
  static Map<Long, User> users = Collections.synchronizedMap(new HashMap<Long, User>());

  @RequestMapping(value="/", method=RequestMethod.POST)
  // 将前端传进来的值封装成一个java的对象user,然后就可以调用对象的方法和属性
  public String postUser(@ModelAttribute User user) {
      users.put(user.getId(), user);
      return "success";
  }
  ```

* `@PathVariable`: 获取在Rest中传入的变量

  ```java
  @RequestMapping("/users/{username}")
  // 此时 @PathVariable String username 可以获得从 @RequestMapping("/users/{username}") 传进来的 `username`的值
  public String userProfile(@PathVariable String username){
      return "user" + username;
  }
  ```

当配置好了`application.properties`文件的内容之后spring boot会自动加载其中的配置信息,如使用Mybaits配置了数据源`sqlSessionFactory`会自动注入到`Mapper`中,所要做的就是在启动类中添加对mapper包扫描`@MapperScan`就可以了.[spring boot(六)-如何优雅的使用mybatis][4]

* spring bean 对象的get/set方法

```java
import lombok.Data;
// 通过 Data 注释可以实现对私有成员的自动 set/get 方法
@Data
public class Result {

    private Integer returnCode;

    private String returnMsg;

    private Object data;
}
```

## MyBatis

* [浅入浅出-SpringBoot-集成-Mybatis][3]

`Mybatis`说白了就是操作数据库的工具,对象关系映射.MyBatis是支持定制化SQL、存储过程以及高级映射的优秀的持久层框架.MyBatis避免了几乎所有的JDBC代码和手动设置参数以及获取结果集.MyBatis可以对配置和原生Map使用简单的XML或注解,将接口和Java的POJOs(Plain Old Java Objects,普通的Java对象)映射成数据库中的记录.
`Mybatis-Spring`: Mybatis针对Spring的适配版本, 可以用依赖注入的方式调用SqlSession

[[springboot-mybatis-architecture.png|springboot-mybatis-architecture]]

一般是`controller`接受前端传进来的url及参数,调用`service`层的核心代码,`service`层调用`dao`层的接口,并通过`mybatis`访问数据库

* controller: 对应的实例是model层
* dao: 对应的实例是po层,dao层编写`interface`后会由spring boot内部帮忙实现
* mybatis: 自动实现的是dao文件夹下的`interface`与数据库的交互

### MyBatis必知必会

* 通过Mapper访问数据库
  * 这里有两层意思:
    * 具体的sql都写在mapper中
    * 上层需要获得mapper去访问数据库
* sql写在哪儿
  * 可以写在定义mapper的interface中
  * 可以写在**Mapper.xml**中: 个人感觉写在xml文件中,能更加方便的使用mybatis的动态sql特性
* SqlSession
  * 我们需要SqlSession去打开一个会话.之后,你可以使用它来执行映射语句,提交或回滚连接,最后,当不再需要它的时候, 你可以关闭session.使用MyBatis-Spring之后,你的bean可以通过一个线程安全的 SqlSession 来注入,基于 Spring 的事务配置 来自动提交,回滚,关闭 session. 不再需要手动关闭SqlSession.
* mybatis配置的xml问题
  * `SelectKey`在Mybatis中是为了解决Insert数据时不支持主键自动生成的问题,他可以很随意的设置生成主键的方式

    | 属性 | 描述 |
    | ------ | ------ |
    | `keyProperty` | selectKey 语句结果应该被设置的目标属性 |
    | `resultType` | 结果的类型.MyBatis 通常可以算出来,但是写上也没有问题.MyBatis 允许任何简单类型用作主键的类型,包括字符串 |
    | `order` | 这可以被设置为 BEFORE 或 AFTER.如果设置为 BEFORE,那么它会首先选择主键,设置 keyProperty 然后执行插入语句.如果设置为 AFTER,那么先执行插入语句,然后是 selectKey 元素-这和如 Oracle 数据库相似,可以在插入语句中嵌入序列调用 |
    | `statementType` | 和前面的相 同,MyBatis 支持 STATEMENT ,PREPARED 和CALLABLE 语句的映射类型,分别代表 PreparedStatement 和CallableStatement 类型 |

    ```xml
    <insert id="insert">
      insert into people (
      name,
      age,
      sex
      )
      values (
      #{name,jdbcType=VARCHAR},
      #{age,jdbcType=VARCHAR},
      #{sex,jdbcType=VARCHAR}
      )
      <selectKey resultType="Long" order="AFTER" keyProperty="id">
          SELECT LAST_INSERT_ID() AS id
      </selectKey>
    </insert>
    ```

* mybatis可以提供批量的功能,以插入功能为例,指定集合是`List`,item是`item`,调用的时候`item.column`就算定义完了,interface

  ```xml
  <insert id="insert">
      insert into table (column)
      values
      <foreach collection ="list" item="item" index= "index" separator =",">
      (#{item.column,jdbcType=INTEGER})
      </foreach>
  </insert>
  ```

### 实现翻页功能

com.github.pagehelper.PageInterceptor[PageHelper-使用方法][18]

### Mybatis SQL xml处理大于号小于号(判断处理)

Mybatis需要通过xml格式处理sql语句时,经常会用到<, <=, >, >=等符号,但是会引起xml格式的错误,这样会导致后台将xml字符串转换为xml文档时报错,从而导致程序错误.我们需要将原符号改成xml中可是被且不会报错的替换符号.

| 原符号 | 替换符号 |
| ------ | ------ |
| < | &lt; |
| <= | &lt;= |
| > | &gt; |
| >= | &gt;= |
| & | &amp; |
| ' | &apos; |
| " | &quot; |

* Mybatis做等值判断时一直报错,因为一开始写的是`fwbdh = 'BAK'`,应该是`fwbdh == 'BAK'`,同时Mybatis的if when 对test表达式对参数进行判断时,可以调用`java.lang.String`中定义的方法

```xml
<if test="fwbdh != null and fwbdh == 'BAK'">
    fwbdh=#{fwbdh}
<if>
```

## lombok

可以化简java对象的代码(POJO)

```java
package com.test.lombok;

import lombok.AccessLevel;
import lombok.Getter;
import lombok.Setter;
import lombok.ToString;
import java.util.Date;

public class GetterSetterExample {
    // 会自动生成 getter 和 setter 方法
    // public int getAge() {
    //     return this.age;
    // }
    // public void setAge(int age) {
    //     this.age = age;
    // }
    @Getter
    @Setter
    private int age = 10;

    // 可以添加参数，指定权限为私有
    @Setter(AccessLevel.PROTECTED) private String name;
}

// 会将对象的属性以 variable=value 的方式输出
@ToString
// 一个集合体 其中包含了Getter Setter RequiredArgsConstructor ToString EqualsAndHashCode
@Data
// 声明对象为非空对象 如果非空对象为空会 throw NPE
@NonNull
```

## 其他基础

* java中的`@Override`是什么意思
  * 是Java5的元数据,自动加上去的一个标志,告诉你说下面这个方法是从父类/接口 继承过来的,重写了一次
  * 可以当注释用,方便阅读
  * 编译器可以给你验证@Override下面的方法名是否是你父类中所有的,如果没有则报错
  * 比如你如果没写@Override而你下面的方法名又写错了,这时你的编译器是可以通过的(它以为这个方法是你的子类中自己增加的方法)
* `class_name.class`: 获取class_name的这个类的类名,返回值等同于`object.getClass()`,但是class_name对应的是类名,object对应的是实例名
* 命令行编译java代码`javac class.java; java class`

### postman

* postman可以将系统常见的请求按照一定的分层统一保存起来
* postman使用post请求时不能直写请求,要选择`Body->raw->JSON(application/json)`然后将参数以json的格式写进里面

### POST方法数据的提交方式

常见的是四种提交方式`application/x-www-form-urlencoded` `multipart/form-data` `application/json` `text/xml`

* `application/x-www-form-urlencoded`: 浏览器的原生 \<form\> 表单,如果不设置 enctype 属性,那么最终就会以 application/x-www-form-urlencoded 方式提交数据；其次,提交的数据按照 key1=val1&key2=val2 的方式进行编码,key 和 val 都进行了 URL 转码

  ```shell
  POST http://www.example.com HTTP/1.1
  Content-Type: application/x-www-form-urlencoded;charset=utf-8

  title=test&sub%5B%5D=1&sub%5B%5D=2&sub%5B%5D=3
  ```

* `multipart/form-data`: 让 \<form\> 表单的 enctype 等于 multipart/form-data.生成了一个 boundary 用于分割不同的字段,为了避免与正文内容重复,boundary 很长很复杂.然后 Content-Type 里指明了数据是以 multipart/form-data 来编码,本次请求的 boundary 是什么内容.消息主体里按照字段个数又分为多个结构类似的部分,每部分都是以 --boundary 开始,紧接着是内容描述信息,然后是回车,最后是字段具体内容（文本或二进制）

  ```shell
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

  ```shell
  POST http://www.example.com HTTP/1.1
  Content-Type: application/json;charset=utf-8

  {"title":"test","sub":[1,2,3]}
  ```

* `text/xml`: XML-RPC（XML Remote Procedure Call）.它是一种使用 HTTP 作为传输协议,XML 作为编码方式的远程调用规范.但是XML结构还是过于臃肿,一般场景用 JSON 会更灵活方便

  ```shell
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

## IntelliJ IDEA

* 新拿到一个项目文件之后,发现java代码不能运行,处理方式如下
  * `file -> Project Structure -> Modules`,如果Modules页无内容可以通过`+`添加项目目录
  * 然后选择包含源代码的目录,点击`Sources`标签将文件夹设置成源代码文件夹,此时文件夹会变成蓝色
  * 此时运行如果报Cannot start compilation: the output path is not specified for module "Test". Specify the out错误,这是因为没有设置项目的output路径,要进行如下修改
    * `file -> Project Structure -> Modules -> Paths`选择Inherit project compile path
    * `file -> Project Structure -> Modules -> Project`在Project compiler output中选择`项目路径+/out`
* 通过右上方运行的 `Application -> edit configuration -> program arguments` 可以自定义运行时的参数
* git控制文件在工程文件夹父目录,想要引用在父目录的git对工程进行管理,`导航栏vcs->enable version control integration`
* 通过idea的`maven project -> install`将项目打包到本地的maven库中,在别的项目中配置好`pom.xml`就可以调用库中的相关依赖,不用手动打包然后放到相关项目的target文件夹中.在sc-jwy项目的dubbo中涉及了将api和service分开来的情况
* 自动生成beans对象的`getter`和`setter``右键 -> Generate -> ConStructor -> 选择全部的的beans明细属性`
* idea提示 **Usage of API documented as @since 1.6+** [Intellij IDEA 出现“Usage of API documented as @since 1.6+”的解决办法][10]
* idea有一个代码质量管理的开源平台,名为 sonar,可以通过idea的插件安装,需要同时安装*SonarLint*和*SonarQube*
* 一个实例打开多个窗口[IntelliJ: Working on multiple projects][19]
* `ctrl + shift + t`->`Create New Test`->`choose member to test`->`chick ok`.或者用`Navigate`->`test`->`Create New Test`

## FAQ

* `java -version`报错: [Could not determine current working directory][1]: 原来Terminal所在的文件夹被删除了,`cd`到别文件夹就可以解决了

## Tip

`java -cp $CLASSPATH` `-cp`参数后面是类路径,是指定给解释器到哪里找到你的.class文件

## Ref

* [Could not determine current working directory][1]
* [String、StringBuilder、StringBuffer 用法比较][2]
* [浅入浅出-SpringBoot-集成-Mybatis][3]
* [spring boot(六)-如何优雅的使用mybatis][4]
* [Spring Bean基本概念][5]
* [Local variable is redundant java][6]
* [How can I initialise a static Map][7]
* [What is a JavaBean exactly][8]
* [How to check if object is null or not except == null][9]
* [Intellij IDEA 出现“Usage of API documented as @since 1.6+”的解决办法][10]
* [How do I get the file extension of a file in Java][11]
* [IllegalArgumentException or NullPointerException for a null parameter][12]
* [关于Try，Catch的正确用法][13]
* [java类似python的range(int start, int end)方法][14]
* [oracle javase Map.getOrDefault][15]
* [org.apache.commons.lang.StringUtils.leftPad][16]
* [How can I pad a String in Java][17]
* [PageHelper-使用方法][18]
* [IntelliJ: Working on multiple projects][19]

[1]: http://blog.csdn.net/bettarwang/article/details/41930949
[2]: https://blog.csdn.net/ithomer/article/details/7669843
[3]: https://gavinlee1.github.io/2017/03/17/%E6%B5%85%E5%85%A5%E6%B5%85%E5%87%BA-SpringBoot-%E9%9B%86%E6%88%90-Mybatis/
[4]: http://www.ityouknow.com/springboot/2016/11/06/springboot(%E5%85%AD)-%E5%A6%82%E4%BD%95%E4%BC%98%E9%9B%85%E7%9A%84%E4%BD%BF%E7%94%A8mybatis.html
[5]: https://blog.csdn.net/qq_24145735/article/details/52549300
[6]: https://stackoverflow.com/a/26436167/7152658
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
[18]: https://github.com/pagehelper/Mybatis-PageHelper/blob/master/wikis/zh/HowToUse.md
[19]: https://stackoverflow.com/a/14637761/7152658