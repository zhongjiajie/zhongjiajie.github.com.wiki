# Java 基础-学习笔记

## Java基础特征

### 程序的一些基本特征

* Java中的主要代码都会位于一个类中,类是通过`class`关键字来定义的,这个例子中我们的主要代码都在HelloWorld类中
* Java是一种**大小写敏感**的语言,例如：
  * class不能写成Class
  * 命名为HelloWorld的类和命名为Helloworld的类是不一样的
* 程序的文件名称必须和类的名称完全相同,Java代码的文件都以类名加.java后缀进行命名
  * 比如HelloWorld类的代码保存在HelloWorld.java文件中
* `public static void main(String[] args)`是一个方法,这是Java程序的入口
  * 任何Java程序的代码都是从这个方法开始执行的
* System.out.println("Hello 天码营！");是一个方法的调用,这行代码向控制台输出了Hello 天码营
  * 这行代码你可能还看不太懂,你现在只需知道：将希望输出信息放到System.out.println(...)的括号内就能在控制台中显示出来
  * 注意System.out.print()和System.out.println()区别,后者会在最后增加一个换行符号

### 标识符

关于Java标识符,我们需要了解以下几点：

* 所有的标识符都应该以字母（A-Z或者a-z）,美元符（$）、或者下划线（_）开始
* 首字符之后可以是字母（A-Z或者a-z）,美元符（$）、下划线（_）和数字的组合
* Java语言自带的关键字不能用作标识符,比如你不能定义一个类或者方法命名为class
* 标识符是大小写敏感的
* 比如blog、$user、_title和__1_content都是合法的标识符；而123blog和-user都是非法标识符

### 代码注释

Java中的注释分为三种类型。

* 单行注释：在注释内容前加两个斜线`//`,则Java编译器会忽略掉`//`的信息
* 多行注释：在要注释的内容前面添加`/*`,在注释的内容后添加`*/`
* 文档注释：在要注释的内容前面添加`/**`,在注释的内容后添加`**/`,这是一种特殊的多行注释,注释中的内容可以用以生成程序的文档,具体用法我们以后讲解。

### 调用代码

在src文件夹中先定义各个类,然后再生成一个主类的入口,在这个主类入口中调用全部要用到的类

```sh
$ cat Post.java

# public class Post {
#     String title; // 成员变量
#     String content; // 成员变量

#     // 成员方法
#     void print() {
#         System.out.println(title);
#         System.out.println(content);
#     }
# }

$ cat HelloWorld.java

# public class HelloWorld {

#     public static void main(String[] args) {
#         Post post = new Post(); // 创建博客对象
#         post.title = "天码营的博客"; // 访问对象属性
#         post.content = "这是我的第一篇博客";  // 访问对象属性
#         post.print(); // 调用对象方法
#     }
# }
```

### 包

在开发过程中,类的数量会越来越多,我们可以通过包（Package）来组织类。包的命名一般以一个组织的域名的反写开头。比如天码营的域名是tianmaying.com,那么天码营开发的代码,包名一般就会以com.tianmaying开头

### 变量

变量（Variable）是在内存中动态存储值的地方。简单地理解,程序的作用就是对变量进行各种运算. java中的类型分为**基本数据类型**以及**引用数据类型**.声明变量的时候要确定变量的数据类型,使用变量之前要对变量进行初始化.

八种基本类型:六种数字类型（四种整数型,两种浮点型）,一种字符类型,还有一种布尔型

* byte(-2^7 - 2^7-1): 占1字节
* boolean: 占1字节
* short(-2^15 - 2^15-1): 占2字节
* char: 占2字节
* int(-2^31 - 2^31-1): 占4字节
* float: 占4字节
* long: 占8字节
* double: 占8字节

注意事项

* byte、short、int和long都可以用十进制、二进制、八进制以及十六进制的方式来表示
* 一个浮点数字面量默认是double类型,如果要定义float类型则要在字面量最后添加f或者F

```java
double a = 1.23;
float b = 1.23F;
float c = 1.23; // 编译错误
```

* 一个整数字面量默认是int类型,如果要定义长整形(long)则要在字面量最后添加l或者L

```java
int a = 100;
long b = 100000L;
long c = 100000;
```

* 将int或者long转换成String数据

```java
int a = 10;
long b = (long)100;
String s1 = Integer.toString(a);
String s2 = Long.toString(b);
```

整数和浮点数的转换,只能将数据从粒度更加细的自动转换成粒度更加大的,不能将粒度大的自动转成粒度细的,类比把小的盒子可以放进大盒子里面但是大盒子不能放在小盒子里面

以上8种基本类型都不是类,Java提供了对应的类,称之为包装类

| 基本类型 | 包装类 |
| ----- | ----- |
| byte | Byte |
| short | Short |
| int | Integer |
| long | Long |
| float | Float |
| double | Double |
| boolean | Boolean |
| char | Character |

每种基本类型所占用的内存空间大小,最大值和最小值,可以通过其包装类来访问。比如为了我们可以这样访问int类型的相关信息

```java
System.out.println("int类型的二进制位数：" + Integer.SIZE);
System.out.println("int类型的最小值：Integer.MIN_VALUE=" + Integer.MIN_VALUE);
System.out.println("int类型的最大值：Integer.MAX_VALUE=" + Integer.MAX_VALUE);
```

* 对大数的记录

结尾的"E+数字"表示E之前的数字要乘以10的“数字”次幂。比如3.14E3就是3.14×1000=3140

一个类可以包含以下类型的变量

* 局部变量：在方法、构造方法或者语句块中定义的变量被称为局部变量。变量声明和初始化都是在方法中,方法结束后,变量就会自动销毁。
* 成员变量：成员变量是定义在类中,方法体之外的变量。这种变量在创建对象的时候实例化。成员变量可以被类中方法、构造方法和特定类的语句块访问。
* 类变量：类变量也声明在类中,方法体之外,但必须声明为static类型。

### 转义字符

| 符号 | 字符含义 |
| ----- | ----- |
| `\n` | 换行 (0x0a) |
| `\r` | 回车 (0x0d) |
| `\f` | 换页符(0x0c) |
| `\b` | 退格 (0x08) |
| `\s` | 空格 (0x20) |
| `\t` | 制表符 |
| `\"` | 双引号 |
| `\'` | 单引号 |
| `\` | 反斜杠 |
| `\ddd` | 八进制字符 (ddd) |
| `\uxxxx` | 16进制Unicode字符 (xxxx) |

### 枚举(enum)

Java 5.0引入了枚举,枚举限制变量只能是预先设定好的值。使用枚举可以减少代码中的bug.将之前用常量表示的大中心转成用枚举类型表示,更加直观易懂,且限定了取值的范围

```java
public class TestEnum {
    enum enumSize{SMALL, MEDIUM, LARGE}
    enumSize size;

    public static void main(String[] args) {
        TestEnum testEnum = new TestEnum();
        testEnum.size = TestEnum.enumSize.MEDIUM;
        System.out.println(testEnum.size);
    }
}
```

### 数组

数组（Array）是程序设计语言中必不可少的一种结构,它用来描述一系列相同类型的数据。一个数组一旦创建后,它的长度是固定的。

```java
// 方法一
int[] anArray;
anArray = new int[3];//初始化一个长度为3的整形数组

anArray[0] = 100;//初始化第一个变量
anArray[1] = 200;
anArray[2] = 300;

// 方法二
int[] anArray = { 100, 200, 300, 400, 500, 600, 700, 800, 900, 1000};
```

### 获取控制台输出

为了获取控制台输入,首先需要一个创建一个`Scanner`对象

* `nextInt()`获取整数`nextFloat()`获取浮点数
* `next()`读取一个字符串`nextLine()`读取一整行

### 运算符

```java
// 对a减1
a++;
a += 1;
a = a + 1;
// 对a加1
a--;
a -= 1;
a = a - 1;
```

* 比较关系运算符是否相等
  * '=='和'!='作为关系运算符只用来比较对象的引用
  * 如果想比较两个对象实际内容是否相同,需要调用对象的equals()方法。比如判断一个字符串str的内容是否为"abcd",应该这样比较

  ```java
  if (str.equals("abcd")) {
  }
  if (str == "abcd") {
  }
  ```

* 逻辑运算符

| 逻辑运算符 | 逻辑关系 |
| ----- | ----- |
| && | 与 |
| \|\| | 或 |
| ！ | 非 |

* 逻辑短路

java支持逻辑短路`&&`前面如果为false整个值都是false,`||`的前面如果为true整个表达式的值都是true

* 位运算符

| 位运算符 | 计算逻辑 |
| ----- | ----- |
| & | 与运算：对于某一位,只要两个操作数都为1,则该位的结果为1,否则为0 |
| \| | 或运算：对于某一位,只要两个操作数有一个为1,则该位的结果为1,否则为0 |
| ^ | 异或运算：对于某一位,如果两个操作数不相同,则该位的结果为1,否则为0 |
| ~ | 非运算：按位补运算符翻转操作数的每一位 |
| << | 二进制左移运算符：左操作数按位左移右操作数指定的位数 |
| >> | 二进制右移运算符：左操作数按位右移右操作数指定的位数 |
| >>> | 二进制右移补零操作符：左操作数的值按右操作数指定的位数右移,移动得到的空位以零填充 |

```java
x = 0011 1100
y = 0000 1101
-----------------
x & y = 0000 1100
x | y = 0011 1101
x ^ y = 0011 0001
~x  = 1100 0011
x << 2 = 1111 0000
x >> 2 = 0000 1111
x >>> 2 = 0000 1111
```

* 三元运算符

```java
booleanExpression ? valueWhenTrue : valueWhenFalse

if (x >= 0) {
    y = x;
} else {
    y = -x;
}
// 可以转换成
y = x >= 0 ? x : -x;
```

### 程序的控制流

java中存在着三种控制结构: 顺序结构 循环结构 选择结构

* 顺序结构
* 循环结构
  * `while`循环: 要满足条件才能才能进入循环
  * `do/while`循环: 先执行了一遍然后再判断是否满足条件进行循环,不管能否满足都会先执行一遍
  * `for`循环:

  ```java
  for(初始化; 布尔表达式; 更新循环控制变量) {
      //循环内容
  }
  // 执行初始化步骤。可以声明一种类型,但可初始化一个或多个循环控制变量,也可以是空语句
  // 检测布尔表达式的值。如果为true,循环体被执行。如果为false,循环终止
  // 执行循环体后面的语句
  // 执行一次循环后,更新循环控制变量
  // 再次检测布尔表达式,循环执行上面的过程
  ```

* 选择结构
  * `if`结构

  ```java
  if (布尔表达式) {
    //布尔表达式的值为true将执行的代码
  }


  if (布尔表达式) {
    //布尔表达式的值为true将执行的代码
  } else {
    //布尔表达式的值为false将执行的代码
  }

  if (布尔表达式1) {
    //布尔表达式1的值为true将执行的代码
  } else if (布尔表达式2) {
    //布尔表达式1为false,布尔表达式2为true将执行的代码
  } else if (布尔表达式3) {
    //布尔表达式1为false,布尔表达式2为false,布尔表达式3的值为true将执行的代码
  } else {
      //以上布尔表达式都不为true将执行的代码
  }
  ```

  * `switch`结构

  ```java
  switch(expression){
      case value :
        //语句
        break; //可选
      case value :
        //语句
        break; //可选
      //可以有任意数量的case语句
      default : //可选
        //语句
  }
  * switch语句中的变量类型只能为String、byte、short、int或者char。
  * switch语句可以拥有多个case语句,每个case后面跟一个要比较的值和冒号。
  * case语句中的值的数据类型必须与变量的数据类型相同,而且只能是常量或者字面常量。
  * 当变量的值与case语句的值相等时,那么case语句之后的语句开始执行,直到break语句出现才会跳出switch语句。
  * 当遇到break语句时,switch语句终止。程序跳转到switch语句后面的语句执行。case语句不必须要包含break语句。如果没有break语句出现,程序会继续执行下一条case语句,直到出现break语句。
  * switch语句可以包含一个default分支,该分支必须是switch语句的最后一个分支。default在没有case语句的值和变量值相等的时候执行。default分支不需要break语句。
  ```

* 控制流的其他组成部分
  * break: 跳出switch选择
  * continue: 从当前循环中跳转到下个循环
  * return: 无条件分支,如果后面跟了变量或值就是该方法的返回值, 单独的的`return;`表示退出当前方法

* 通过控制流控制的流程图

```java
// 用工作流创建简单的博客系统
import java.util.Scanner;

public class BlogApp {
    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);
        while (true) { // 1
            String command = scanner.next();
            System.out.println(command);

            if (command.equals("exit")) { // 2
                break; // 3
            } else if (command.equals("create")) {
                // 处理创建博客的逻辑
            } else if (command.equals("list")) {
                // 处理显示博客列表的逻辑
            } else if (command.equals("show")) {
                // 处理显示博客内容的逻辑
            } else if (command.equals("delete")) {
                // 处理删除博客的逻辑
            } else {
                continue; // 4
            }
        }
        scanner.close();
    }
}
```

* Java利用for语句引入了更为简单的方式来进行Java数据及容器的操作. 通过这种方式,我们可以不用引入额外的控制变量。以遍历数组为例： 一般的for循环:

```java
// 比较原始的方法
String[] sentences = {"hello", "thank u", "thank u very much"};
for (int index = 0; index < sentences.length; index++) {
    System.out.println(sentences[index]);
}
// 不引入额外变量的方式
String[] sentences = {"hello", "thank u", "thank u very much"};
for (String sentence : sentences) {
    System.out.println(sentence);
}
```

### 定义和使用类

#### 源文件声明规则

当在一个源文件中定义多个类,并且还有import语句和package语句时,要特别注意这些规则。

* 一个源文件中**只能有一个**public类
* 一个源文件**可以有多个**非public类
* 源文件的名称应该和public类的类名保持一致。例如：源文件中public类的类名是Employee,那么源文件应该命名为Employee.java。
* 如果一个类定义在某个包中,那么package语句应该在源文件的首行。
* 如果源文件包含import语句,那么应该放在package语句和类定义之间。如果没有package语句,那么import语句应该在源文件中最前面。
* import语句和package语句对源文件中定义的所有类都有效。在同一源文件中,不能给不同的类不同的包声明。

#### 类基础

编写Java程序,简言之就是两件事情

* 定义类
* 使用类

定义类的工作包括

* 定义类的属性（也称为成员变量）
* 定义类的方法
* 定义类的构造方法（也称构造器或者构造函数）

使用类的工作包括

* 基于类创建对象（即访问类的构造器）
* 访问类的属性
* 访问类的方法

类和Java文件的关系

* 一般情况下,都是一个类一个`.java`文件
* 如果一个`.java`文件里有多个类,只可能有一个`public`的类,而且文件名必须和`public`类同名
* 如果文件里所有类都不是`public`的,那么文件名和任意一个类同名即可

#### 成员变量的可见性

定义成员变量时,可以用private、protected或者public进行修饰,可以控制外部的可见性

* `private`：表示任何其他类不能直接访问该成员变量,只有该类自身可以访问
* `protected`：表示只有该类自身及其子类,以及与该类同一个包的类,可以访问该成员变量
* `public`：表示任何类都可以直接访问该成员变量
* 没有修饰：表示同一个包的类可以访问该成员变量

```java
package com.tianmaying
class Car {
    int speed;
    int color;
}

package com.tianmaying
class Driver {
    public static void main(String args[]) {
      // 类Driver和Car在同一个包中,所以可以在Driver使用Car的属性
        Car myCar = new Car();
        myCar.speed = 100;
    }
}
```

#### 成员变量的类型

成员变量的类型可以是基本类型,也可以是引用类型（如数组、字符串类型）

```java
class Car {
    private int speed;
    private int color;
    private Engine engine;  // 引用类型
}

class Engine {
    private double power;
}
```

#### 定义方法

一个相对独立的计算过程,可以通过一个方法来完成,在需要的时候即可复用这样的过程,这样可以使得程序更细清晰易懂

```java
class Calculator {
    public int add (int a, int b) {
        return a + b;
    }
}
```

#### 方法重载

方法名相同,但是参数不同的现象,称之为**方法重载**.方法的返回值和参数构成了方法的签名.

#### 定义构造器

构造器用于创建对象。构造器类似于普通方法,但是有两个特殊的地方

* 方法名称必须和类名相同
* 不允许定义返回类型

如果你没有定义任何构造器,则编译器会自动帮你生成一个构造器,称之默认构造器

```java
class Post {
    private String title;
    private String content;
}
// 没有显示定义构造器,系统会默认给一个构造器因此我们可以用new来调用默认构造器,构造器也可以用`public`和`private`来修饰,用了`private`外部就不能用new方法来运行
Post post = new Post();

// 构造器重载
class Post {
    private String title;
    private String content;

    public Post(String title, String content) {
        // 如果一个类的方法或者构造器中的参数与自己的成员变量重名的时候,就可以使用this来进行区别。其它大部分情况下,实际上并不需要使用this
        this.title = title;
        this.content = content;
    }
}
// 构造函数具有两个参数。this表示的是当前对象,表示将参数title和content赋给自己对应的成员变量 所以用这个构造器来创建对象时要传入两个参数的内容,此时Post post = new Post();的方法会报错,除非我们显式的增加一个构造器`public Post() { }`
Post post = new Post("文章的标题", "文章的内容");

// 使用this访问构造器
class Post {
    private String title;
    private String content;

    // 第一个构造器
    public Post(String title) {
        this.title = title;
    }

    // 第二个构造器
    public Post(String title, String content) {
        this(title);
        this.content = content;
    }
}
// 在第二个构造器中,this(title);这一行代码表示调用第一个构造器。 在构造器比较复杂时,这种方式可以让代码更加简洁
```

##### 重看新建语句

```java
// Car myCar表示声明了一个Car类型的变量myCar,即myCar是一个引用类型变量
// new关键字表示创建一个对象
// Car()则是构造器的调用,对创建的对象进行初始化
Car myCar = new Car();
// 每次用new创建一个对象,就会在堆中分配新的内存来保存新的对象信息,而myCar这个引用变量本身则存储在栈中
```

##### 创建对象

* 声明：声明一个对象,包括对象名称和对象类型。
* 实例化：使用关键字new来创建一个对象。
* 初始化：使用new创建对象时,会调用构造方法初始化对象。

#### java中堆和栈的区别

堆和栈都是Java中常用的存储结构,都是内存中存放数据的地方

* 在方法中定义的基本类型变量和引用类型变量,其内存分配在栈上,变量出了作用域（即定义变量的代码块）就会自动释放
* 堆内存主要作用是存放运行时通过new操作创建的对象

[关于栈和堆更加形象的介绍在](https://course.tianmaying.com/java-basic+object-usage#),引用类型变量指的是这个变量存储在栈中,但是其成员变量及里面的明细全部保留在堆中,**可以直观地认为myCar变量保存的就是所创建对象在堆中的地址0x6E34,即myCar引用了一个对象,这正是引用类型变量这个叫法的原因**

基本的数据类型的值存储在栈中,作用域结束这些在栈中的内存会自动释放

#### 访问对象属性

类的内部可以通过`this`来访问自身的属性,在外部(即其它类中)也可以访问一个类的非`private`属性,通过`对象名.属性名`的方式进行访问

[方法调用过程的示例图](https://course.tianmaying.com/java-basic+object-usage#)

[看到了](https://course.tianmaying.com/java-basic+object-usage#)

#### 初始化成员变量

```java
// 成员变量可以直接赋值
class Post {
    private String title = "默认标题";
    private String content = "默认内容";
}
// 通过final关键字赋值
class Post {
    private String title = "默认标题";
    private String content = initContent();

    private final String initContent() {
        return "默认内容";
    }
}
// 通过构造块初始化
class Post {
    private long id;
    private String title;
    private String content;

    {
        title = "默认标题";
        content = "默认内容";
    }
    // 两个构造器内部虽然没有初始化title和content,但是由于构造块的存在,这两个成员变量会进行赋值
    public Post() {
    }

    public Post(long id) {
        this.id = id;
    }
}
```

### 字符串

一个字符串就是一个字符序列,字符串被广泛应用于 Java 编程。Java语言将字符串作为String类型的对象进行处理.

```java
// str1的值为null,表示没有指向任何字符串对象
String str1;
// str2已经指向了一个字符串对象,这个对象的字符序列内容为空
String str2 = "";
// str3是显式地调用构造函数创建字符串对象,该对象的字符序列内容为空,与第二行代码是基本一样的
String str3 = new String();

String str1 = "abc";
String str2 = str1 + "def";
str1 += "def";

// shustr
String str = "123456";
str.substring(3); // 从下标3（注意下标从0开始）开始截取一个子字符串
System.out.println(str); // str本身不可变,所以打印出来依然是123456
String str2 = str.substring(3); // 将产生的新对象赋值给一个新的引用变量
System.out.println(str2); // str2的内容为456
```

* format方法

```java
String name = "David";
int age = 18;
String hobby = "篮球";
String formatString = "我的名字是%s,我今年%d岁,我的爱好是%s";
String output = String.format(formatString, name, age, hobby);
// 方法一
System.out.println(output);
// 方法二
System.out.format(formatString, name, age, hobby);
```

* format方法的formatter

| 字符 | 用以格式化的数据类型 |
| ----- | ----- |
| d | 整数型(10进制 ) |
| c | Unicode字符 |
| b | Boolean值 |
| s | String |
| f | 浮点数(10进制) |
| e | 浮点数(科学计数) |
| x | 整数(16进制) |

* String常用方法的比较

| 方法 | 功能 |
| ----- | ------ |
| boolean equals(Object anObject) | 判断内容是否相同 |
| boolean equalsIgnoreCase() | 判断内容是否相同,在比较时忽略字母大小写 |
| int compareTo(String anotherString) | 比较两个字符串的字典顺序 |
| int compareToIgnoreCase(String anotherString) | 比较两个字符串的字典顺序,在比较时忽略字母大小写 |
| == | 比较两个引用,是否指向同一个String对象 |

equals()与==的区别:两个字符串变量指向的字符序列内容完全一样,equals()返回true；如果两个字符串变量指向同一个对象,==返回true

* String查找

| 方法 | 功能 |
| ----- | ------ |
| char charAt(int index) | 返回指定索引index位置上的字符,索引范围从0开始 |
| int indexOf(String str) | 从字符串开始检索str,并返回第一次出现的位置,未出现返回-1 |
| int indexOf(String str,int fromIndex) | 从字符串的第fromIndex个字符开始检索str |
| int lastIndexOf(String str) | 查找最后一次出现的位置 |
| int lastIndexOf(String str,int fromIndex) | 从字符串的第fromIndex个字符查找最后一次出现的位置 |
| boolean startsWith(String prefix,int toffset) | 测试此字符串从指定索引开始的子字符串是否以指定前缀开始 |
| boolean startsWith(String prefix) | 测试此字符串是否以指定的前缀开始 |
| boolean endsWith(String suffix) | 测试此字符串是否以指定的后缀结束 |
| boolean contains(String str) | 测试此字符串是否包含指定的字符串 |

* String的替换

| 方法 | 功能 |
| ----- | ------ |
| String replace(char oldChar,char newChar) | 把原来的oldChar字符替换为newChar字符,返回新串 |
| String replace(CharSequence target,CharSequence replacement) | 把原来的target子序列替换为replacement序列,返回新串 |

```java
String str1 = "abcabcabcxyz";
String str2 = str1.replace("abc", "x");
// xxxxyz
```

* String的截取

| 方法 | 功能 |
| ----- | ------ |
| String substring(int beginIndex) | 返回一个新的字符串,它是此字符串的一个子字符串 |
| String substring(int beginIndex,int endIndex) | 返回一个新的字符串,它从下标beginIndex开始到endIndex-1的子串 |
| String trim() | 把字符串前后的空格都删除,返回新串 |

* StringBuffer

`StringBuffer`表示可变长的和可修改的字符序列。我们可以StringBuffer进行插入或者追加字符序列、翻转字符序列等操作

StringBuffer必须通过构造函数进行初始化,它有三个构造方法

* `StringBuffer()`： 默认的构造方法预留16个字符的空间
* `StringBuffer(int size)`： 第二种形式接收一个整数参数,显示的设置缓冲区的大小
* `StringBuffer(String str)`： 第三种形式接收一个String参数,设置StringBuffer对象的初始内容,同时多预留16个字符的空间

| 方法 | 功能 |
| ------ | ------ |
| int length() | 得到当前StringBuffer的长度 |
| int capacity() | 得到总的分配容量 |
| void ensureCapacity(int capacity) | 为构造好的StringBuffer预分配空间,设置缓冲区的大小,在已知需要追加大量的字符的情况下很有用 |
| void setLength(int len) | 在StringBuffer对象内设置缓冲区的大小 |
| char charAt(int index) | 从StringBuffer对象中得到单个字符 |
| void setCharAt(int index, char ch) | 将StringBuffer的index位的字符置为ch |
| void getChars(int sourceStart, int sourceEnd, char target[], int targetStart) | 将StringBuffer的子字符串复制给数组 |
| StringBuffer append(Object obj) | 将其他类型数据的字符串形式拼接到StringBuffer对象后面 |
| StringBuffer append(String str) | 将String类型的字符串拼接到StringBuffer对象后面 |
| StringBuffer append(StringBuffer sb) | 将StringBuffer类型的字符串拼接到StringBuffer对象后面 |
| StringBuffer append(char[] str) | 将字符数组类型的字符串拼接到StringBuffer对象后面 |
| reverse() | 在StringBuffer对象中的字符串反转 |

```java
StringBuffer sb = new StringBuffer();
sb.append("abc");
sb.append("123");
sb.append("xyz");
sb.reverse();
System.out.println(sb.toString());

sb.setCharAt(2, 'X');  // setCharAt 要用单引号,不能用双引号
```

* String和StringBuffer的比较

StringBuffer的许多方法和String类都差不多,**功能几乎一模一样**

String类型和StringBuffer类型的主要区别其实在于**String是不可变的对象**, 因此在每次对String对象进行改变的时候其实都会生成一个新的String对象。所以经常改变内容的字符串最好不要用String ,因为每次生成对象都会对系统性能产生影响。

使用StringBuffer类则会对StringBuffer对象本身进行操作,而**不是生成新的对象**。所以在一般情况下我们推荐使用StringBuffer,特别是字符串对象经常改变的情况下。StringBuffer类的操作性能要优于String。

了解了这个区别,我们也应该比较明确两者的使用场景了。

* 使用String的场景：在字符串不经常变化的场景中可以使用String类,例如常量的声明、少量的变量运算。
* 使用StringBuffer类的场景：在频繁进行字符串运算（如拼接、替换、删除等）,并且运行在多线程环境中,则可以考虑使用StringBuffer,例如XML解析、HTTP参数解析和封装。

### 静态变量和静态方法

* 静态变量

类的成员变量中,用`static`修饰的变量称为 静态变量 或者 类变量,而没有用static修饰的变量则是普通变量。对于普通成员变量,每创建一个该类的实例就会创建该成员变量的一个拷贝,分配一次内存。由于成员变量是和类的实例绑定的,所以需要通过对象名进行访问,而不能直接通过类名对它进行访问。

而对于静态变量在内存中只有一份,Java虚拟机（JVM）只为静态变量分配一次内存,在加载类的过程中完成静态变量的内存分配。由于静态变量属于类,与类的实例无关,因而可以直接通过类名访问这类变量。

```java
public class Post {

    private String title;
    private String content;

    public static int count = 0;

    public Post(){
        count++;
    }
}
```

title和content是我们之前定义的实例成员变量,每个Post实例都独立的拥有title和content属性,此时修改这两个字段的值,对其他Post实例不会有影响。

我们再来看count,我们将其声明为static,表明count是个静态变量。当我们修改count的值时,所有实例的count值都会改变。每当我们实例化一个Post对象,我们使count值+1,此时,我们可以直接通过Post.count 得到一共有多少Post实例

* 静态方法

除了在成员变量前加static修饰符外,我们还可以在方法前加修饰符,表明该方法与某个具体实例无关,仅仅是该类的一个公共方法

```java
public class Post {

    private String title;
    private String content;

    private static int count = 0;

    public Post(){
        count++;
    }

    public static int getCount(){
        return count;
    }
}
```

这里我们不希望count属性直接暴露为公开的属性,因为公开后,任何地方都可以通过Post.count++来改变count值。我们只希望在实例化时使count值+1。因此我们可以将count声明为私有变量

同时我们又希望能够直接通过Post类得到当前Post实例的数量,因此我们声明了一个静态的getCount方法。声明后,我们不需要实例化Post类,直接通过`类名.静态方法名`访问

```java
Post.getCount()
```

声明成static的方法有几条限制：

* 仅能调用其他的static方法
* 只能访问static数据
* 不能以任何方式引用this或super: 静态方法可以直接通过类名调用,任何的该类的实例也都可以调用它的静态方法,因此静态方法中不能用this和super关键字

在一个static方法中引用任何实例变量都是非法的

* static 修饰代码块

类似于静态变量和静态方法,有static修饰的代码块称为静态代码块。

它独立于类成员,可以有多个,JVM加载类的时候会执行这些静态代码块,如果static代码块有多个,JVM则会按照它们在类中出现的顺序依次执行它们,且每个代码块只能执行一次。我们可以利用静态代码块可以对一些static变量进行赋值。

如果我们的Post数量是从数据库中取得的,此时如果简单的给count赋值为1明显是不对的,此时我们可以通过静态代码段在类加载进来时执行获取count值的代码块：

```java
public class Post {

    private String title;
    private String content;

    private static int count = 0;

    // 加载类的时候会先执行这里的代码
    static {
        count = 100; //这里假设100是从数据库中获取Post的数量
    }

    public Post(){
        count++;
    }

    public static int getCount(){
        return count;
    }
}
```

* 回顾

为了给标识每篇博客,我们可以给Post类增加一个类型为long的属性id,让创建的每篇博客的id值是从0开始递增的,我们如何来实现这个功能呢？

这个时候static的count属性就可以排上用场了。只需要在Post的构造函数中去增加count的值,然后将其赋给id,就能得到id值递增的一组Post对象了

```java
public class Post {
    private long id;
    private String title;
    private String content;

    private static int count = 0;

    public Post(){
        id = count++; // count的类型为int,这里Java编译器会自动将int转换为long
    }

    public Post(String title, String content) {
        this.id = count++;
        this.title = title;
        this.content = content;
    }
}
```

### 泛型

能否只定义一个类就能满足坐标既可能为int类型,也可能为double类型的情况呢

```java
// cat Point.java
public class Point<T> {
    private T x;
    private T y;

    public T getX() {
        return x;
    }

    public void setX(T x) {
        this.x = x;
    }

    public T getY() {
        return y;
    }

    public void setY(T y) {
        this.y = y;
    }
}

// cat Test.java
public class Test{
    public static void main(String[] args){

        // 坐标为int类型,把int类型的包装类Integer作为参数传入泛型类中
        Point<Integer> point1 = new Point<Integer>();
        point1.setX(1);
        point1.setY(1);

        // 坐标为double类型,把double类型的包装类Double作为参数传入泛型类中
        Point<Double> point2 = new Point<Double>();
        point2.setX(3.456);
        point2.setY(4.789);
    }
}
```

多个泛型类型

```java
public class Triple<A, B, C> {
    private A a;
    private B b;
    private C c;
}
```

泛型方法

```java
public class Printer {
    public static <T> void printArray(T[] objects) {
        if (objects != null) {
            for(T element : objects){
                System.out.printf("%s",element);
            }
        }
    }

    public static void main(String[] args) {
        Integer[] intArray = { 1, 2, 3, 4, 5 };
        Character[] charArray = { 'T', 'I', 'A', 'N', 'M', 'A', 'Y', 'I', 'N', 'G' };

        printArray(intArray);
        printArray(charArray);
    }
}
```

### java集合

```java
public class PostRepository {

    private static ArrayList<Post> posts = new ArrayList<Post>();

    public static void add(Post post) {
        posts.add(post);
    }

    public static Post getPostById(long id) {
        for (Post post : posts) {
            if (post.getId() == id) {
                return post;
            }
        }
        return null;
    }

    public static void remove(long id) {
        for (Post post: posts) {
            if (post.getId() == id) {
                posts.remove(post);
                return;
            }
        }
    }

    public static ArrayList<Post> getAll() {
        return posts;
    }
}
```

ArrayList的用法很简单,可以通过`add`方法增加元素,通过`remove`方法删除元素,遍历ArrayList的方法是一种特殊的`for`循环。也可以使用迭代器Iterator类来完成遍历。Iterator主要有两个方法,基于这两个方法就能进行遍历操作：`next()`方法来获取序列的下一个元素,`hasNext()`检查序列中是否还有元素

```java
public static void remove(long id) {
    Iterator<Post> iterator = posts.iterator();
    while (iterator.hasNext()) {
        Post post = iterator.next();
        if (post.getId() == id) {
            posts.remove(post);
            return;
        }
    }
}
```

* Map

每一组映射作为一个<键,值>对保存在Map容器中.Map和List一样是一种接口.Map具有两个泛型参数,第一个是键的类型,第二个是值的类型。类型不能是原生类型,必须是引用类型.因此这里第一个类型是long的包装类`Long`

* `put`方法可以增加一个键值对
* `get`方法就能根据键获取到值
* `remove`方法可以删除键对应的元素

### 封装

封装是一种隐藏信息的技术,是将一个系统中的结构和行为通过类来划分的过程。即通过定义一组类,将特定的数据组合到某一个类中,形成一个整体,将该隐藏的数据进行保护,只对外暴露这些数据的访问的方法.封装代码有两个好处：

* 代码使用者无需考虑实现细节就能直接使用它,同时不用担心不可预料的副作用,别人不能随便修改内部结构
* 在外部接口保持不变的情况下,自己可以修改内部的实现

* 继承

继承是一种类和类之间的关系,是面向对象系统的基石.我们可以把共性的结构和行为放到父类中,子类可以通过继承复用父类中的代码,并且根据自己的需要进行扩展.使用`extends`关键字表示继承关系.利用继承的方法,可以重用已存在类的方法和属性,而不用重写这些代码。被继承的类称为超类（super class）,派生类称为子类（subclass）

```java
// cat Graph.java
class Graph {

    String name;

    public Graph(){}

    public Graph(String name) {
        this.name = name;
    }

    public void show() {
        System.out.println("I'm a graph");
    }
}

// cat Rectangle.java
class Rectangle extends Graph {

    int width;
    int height;

    public Rectangle(){
        super();
    }

    public Rectangle(String name) {
        super(name);
    }

    public Rectangle(int width, int height,String name) {
        this(name);
        System.out.println("My width is:" + width + "my height is :"+ height);
    }

    public void show() {
        super.show();
        System.out.println("at the same time I'm a Rectangle");
    }
}
```

构造函数的调用

Java默认地首先调用父类的不带参数的构造方法.`this`表示对当前对象的引用,而`super`表示对父类对象的引用.如果一个类的构造函数的第一语句既不是`this()`也不是`super()`时,就会隐含的调用`super()`

方法覆盖

如果子类中有和父类中非`private`的同名方法,且返回类型和参数表也完全相同,就会覆盖从父类继承来的方法。当两个方法形成重写关系时,可以在子类中通过super关键字调用父类被重写的方法。比如Retangle就覆盖了Graph的show方法,同时在show方法中通过`super.show()`;调用了父类的show方法

* 常量-final关键字

final 修饰变量：一个变量可以声明为final,这样做的目的是阻止它的内容被修改（类似于C/C++中的const）,final变量的所有字符选择大写是一个普遍的编码约定,用final修饰的变量在实例中不占用内存,它实质上是一个常数

final 修饰方法：被final修饰的方法可以被子类继承,不能被子类的方法覆盖,因此,如果一个类不想让它的子类覆盖它的某个成员方法,就可以在该成员方法前面加上final关键字。由于父类中的private成员方法是不能被子类覆盖的,所有有private限制的成员方法默认也是final的。使用final修饰方法除了不想让子类覆盖之外,还有一个原因就是高效,Java编译器在遇到final关键字修饰的方法时会使用内联机制,省去函数调用的开销,大大提高执行效率。

final 修饰类

由final修饰的类是不能继承的,因此,如果设计类的时候不想让该类被继承,就在该类的前面加上final关键字

### 抽象类与接口

#### 抽象类

在面向对象的领域一切都是对象,所有的对象都是通过类来描述的。如果我们要定义的一个类没有足够的信息来描述一个具体的对象,还需要其他的具体类来支持,这个时候我们可以考虑使用抽象类。在类定义的前面增加`abstract`关键字,就表明一个类是抽象类。

```java
abstract class Graph {

    String name;

    public Graph(){}

    public Graph(String name) {
        this.name = name;
    }

    public void show() {
        System.out.println("I'm a graph");
    }
}
```

abstract关键字同样可以用来声明抽象方法,抽象方法只包含一个方法名,而没有方法体。抽象方法没有定义,方法名后面直接跟一个分号,而不是花括号。声明抽象方法会带来以下两个结果：

* 如果一个类包含抽象方法,那么该类必须是抽象类。
* 任何子类必须重写父类的抽象方法,否则就必须声明自身为抽象类

一般情况下,我们将一个类声明为abstract的,是因为它包含了没有具体实现的抽象方法。比如说我们给Graph类增加一个求面积的方法area(),因为我们不知道图形的形状,我们是无法给出实现的,只能交给特定的子类去实现,这时我们只能将area()声明为abstract的,代码如下

```java
abstract class Graph {

    String name;

    public Graph(){}

    public Graph(String name) {
        this.name = name;
    }

    public void show() {
        System.out.println("I'm a graph");
    }

    public abstract double area();
}

// 这时Rectangle类就必须给出area()方法的实现,否则它自己也必须用abstract修饰

class Rectangle extends Graph{

    double width;
    double height;

    public double area() {
        return width * height;
    }
}
```

#### 接口

接口`Interface`是一组抽象方法的集合。接口中定义的方法没有方法体,它们以分号结束。接口也和抽象类一样,无法被实例化,但是可以被实现.一个实现接口的类,必须实现接口内所描述的所有方法,否则就必须声明为抽象类。接口中的方法都是外部可访问的,因此我们可以不需要用public修饰.接口中也可以声明变量,一般是`final`和`static`类型的,要以常量来初始化,实现接口的类不能改变接口中的变量

```java
interface Animal {

    static final int TIMES_OF_EATING = 3;

    void eat();
    void sleep();
}

interface TerrestrialAnimal extends Animal {

    void run();
}
```

* 接口实现

类使用implements关键字实现接口,类需要对接口中的每一个方法都给出实现。

```java
class Cat implements Animal {

    public void eat() {
        System.out.println("eat");
    }
    public void sleep() {
        System.out.println("sleep");
    }
}
```

* 抽象类和接口的比较

相同点：

* 都不能被实例化
* 都包含抽象方法,这些抽象方法用于描述系统能提供哪些服务,而这些服务是由子类来提供实现的
* 在系统设计上,两者都代表系统的抽象层,当一个系统使用一棵继承树上的类时,应该尽量把引用变量声明为继承树的上层抽象类型,这样可以提高两个系统之间的松耦合

不同点：

* 在抽象类中可以为部分方法提供默认的实现,从而避免在子类中重复实现它们；但是抽象类不支持多继承。接口不能提供任何方法的实现,但是支持多继承。
* 接口代表了接口定义者和接口实现者的一种契约；而抽象类和具体类一般而言是一种is-a的关系,即两者在概念本质上是不同的。

### 异常处理

* try与catch解决程序异常

```java
public class HelloWorld {
    public static void main(String[] args) {
        // try代码有异常 异常点以后代码不执行 直接执行catch以及之后的代码
        try {
            int x = 5 / 0;
            System.out.println(x);
        } catch (Exception e) {
            // 展开错误栈
            e.printStackTrace();
        }
        System.out.println("program is still running here!");
    }
}
```

* throws关键字: 如果一个方法中的语句执行时可能生成某种异常,但是并不能确定如何处理,则此方法应声明抛出异常,表明该方法将不对这些异常进行处理,而由该方法的调用者负责处理

```java
public class HelloWorld {
    // throws关键字将方法异常交给其调用者
    private static void foo() throws Exception {
        int x = 5 / 0;
        System.out.println(x);
    }

    public static void main(String[] args) {
        try {
            foo();
        } catch (Exception e) {
            e.printStackTrace();
        }
        System.out.println("program is still running here!");
    }
}
```

* 自定义异常与Throw关键字
  * ArithmeticException（在算术运算中发生的异常,如除以零）
  * NullPointerException（变量还没有指向一个对象,就引用这个对象的成员）
  * ArrayIndexOutOfBoundsException（访问数组对象中不存在的元素）

用户自定义异常类,只需继承Exception类即可。在程序中使用自定义异常类,大体可分为以下几个步骤：

* 创建自定义异常类
* 在方法中通过throw关键字抛出异常对象
* 如果在当前抛出异常的方法中处理异常,可以使用try-catch语句捕获并处理；否则在方法的声明处通过throws关键字指明要抛出给方法调用者的异常,继续进行下一步操作
* 在出现异常方法的调用者中捕获并处理异常

```java
// cat BlogAppException.java
public class BlogAppException extends Exception {

    private static final long serialVersionUID = 1L;

    private String command;// 可以给自定义异常增加成员变量,用以保存额外的异常信息

    public BlogAppException(String command) {
        this.command = command;
    }

    public String toString(){
        return "Exception happened when executing command " + command;
    }
}

// cat HelloWorld.java
public class HelloWorld {

    private static void bar() throws BlogAppException {
        System.out.println("let's assume BlogAppException happened when executing `create` command");
        // 为了演示,这里我们假设执行create命令时,抛出了异常
        throw new BlogAppException("create");
    }

    private static void foo() throws ArithmeticException {
        int x = 5 / 0;
        System.out.println(x);
    }

    public static void main(String[] args) {
        try {
            foo();
            bar();
        } catch (Exception e) {
            e.printStackTrace();
        }
        System.out.println("program is still running here!");
    }
}
```

* catch多个异常

```java
public class HelloWorld {

    public static void main(String[] args) {
        try {
            foo();
            bar();
        // 分别按照顺序查看多个异常,当有一个异常匹配中的时候就按照顺序检查异常
        } catch (BlogAppException e) {
            e.printStackTrace();
        } catch (ArithmeticException e) {
            e.printStackTrace();
        } catch (Exception e) {
            e.printStackTrace();
        }

        System.out.println("program is still running here!");
    }
}
```

* finally关键字

在try/catch语句后,我们还可以有个finally语句,finally语句中的代码块不管异常是否被捕获总是要被执行的。我们将上面的程序作如下修改,来看看finally语句的用法与作用

```java
public class HelloWorld {

    public static void main(String[] args) {
        try {
            foo();
            bar();
        } catch (BlogAppException e) {
            e.printStackTrace();
            return;
        } catch (ArithmeticException e) {
            e.printStackTrace();
            return; // 即使这里return了,依然会执行finally中的语句
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            System.out.println("programe will run `finally` code block!");
        }

        System.out.println("program is still running here!");
    }
}
```

### Java 基础 IO

Java IO 是一套Java用来读写数据（输入和输出）的API。主要涉及文件,网络数据流,内存缓冲等的输入输出。Java IO中的一个核心概念是流（Stream）,从外部（包括磁盘文件、键盘、网络套接字）读入到内存中的数据序列称为输入流,从内存写入到外部设备的数据序列称为输出流。**在最底层,所有的输入/输出都是字节形式的。基于字符的流只为处理字符提供方便有效的方法**

流中的数据既可以是未经加工的原始二进制数据,也可以是经一定编码处理后符合某种格式规定的特定数据。因此Java中的流分为两种：

* 字节流：数据流中最小的数据单元是字节,多用于读取或书写二进制数据
* 字符流：数据流中最小的数据单元是字符, Java中的字符是Unicode编码,一个字符占用两个字节

* 字节流

字节流的最顶层是两个抽象类：`InputStream`和`OutputStream`其他关于处理字节的类都是它们的子类,这些子类对不同的外设进行处理,例如磁盘文件,网络连接,甚至是内存缓冲区。

| 类 | 功能 |
| ------ | ------ |
| BufferedInputStream | 缓冲输入流 |
| BufferedOutputStream | 缓冲输出流 |
| ByteArrayInputStream | 从字节数组读取的输入流 |
| ByteArrayOutputStream | 向字节数组写入的输出流 |
| FileInputStream | 读取文件的输入流 |
| FileOutputStream | 写文件的输出流 |
| PrintStream | 包含print() 和 println()方法的输出流 |
| InputStream | 描述输入流的抽象类 |
| OutputStream | 描述输出流的抽象类 |

抽象类InputStream 和 OutputStream中定义两个关键的抽象方法`read()`和`write()`

```java
import java.io.*;

public class CopyFileByte {
   public static void main(String args[]) throws IOException
   {
      FileInputStream in = null;
      FileOutputStream out = null;
      try {
         in = new FileInputStream("input.txt");
         out = new FileOutputStream("output.txt");
         int c;
         while ((c = in.read()) != -1) { // 返回-1 表示达到文件结尾
            out.write(c);
         }
      }finally {
         if (in != null) {
            in.close();
         }
         if (out != null) {
            out.close();
         }
      }
   }
}
// 字节流的每次操作都是一个数据单位——字节。假如input.txt文件中包含“Hello world”,那么它将复制完'H'之后,再复制'e',接下来复制'l',直到其结束。in.read()每次从输入流中读取一个字节,如果达到文件末尾就返回-1。注意使用完输入输出流,一定调用close()方法将其关闭
```

* 字符流

Java 字符流用于处理16位 unicode 的输入和输出。字符流的两个顶层抽象类是Reader和Writer,分别定义了关键方法read()和write(),表示对字符的读写。

| 类 | 功能 |
| ------ | ------ |
| BufferedReader | 缓冲输入字符流 |
| BufferedWriter | 缓冲输出字符流 |
| CharArrayReader | 从字节数组读取的字符输入流 |
| CharArrayWriter | 向字节数组写入的字符输出流 |
| FileReader | 读取文件的字符输入流 |
| FileWriter | 写文件的字符输出流 |
| Reader | 描述字符输入流的抽象类 |
| Writer | 描述字符输出流的抽象类 |

```java
import java.io.*;

public class CopyFileCharacter {
   public static void main(String args[]) throws IOException
   {
      FileReader in = null;
      FileWriter out = null;
      try {
         in = new FileReader("input.txt");
         out = new FileWriter("output.txt");

         int c;
         while ((c = in.read()) != -1) {
            out.write(c);
         }
      } finally {
         if (in != null) {
            in.close();
         }
         if (out != null) {
            out.close();
         }
      }
   }
}
```

这里使用的FileReader和FileWriter,它们操作的最小单位是一个字符16 bits,而FileInputStream和FileOutputStream最小单位则是一个字节8 bits.

* 标准流

所有的编程语言都提供了对标准 I/O 流的支持,即用户可以从键盘上进行输入,并且从控制台屏幕上输出。Java提供了以下的三种标准流：

* Standard Input： 用以将数据输入给用户的程序,通常键盘作为标准输入流,表示为System.in,其类型是InputStream
* Standard Output：用以输出用户程序产生的数据,通常控制台屏幕作为标准输出流,表示为 System.out,其类型是PrintStream
* Standard Error: 这是用来输出用户产生的错误数据,通常控制台屏幕作为标准错误流,表示为 System.err,类型和System.out相同是PrintStream

```java
import java.io.*;

class ConsoleInOut {
    public static void main(String args[]) throws IOException {
        InputStreamReader isr = null;
        try {
            isr = new InputStreamReader(System.in);
            System.out.println("Enter characters, 'q' to quit.");
            char c;
            do {
                // read()方法从控制台读入单个字符 读入字符串readLine()
                c = (char) isr.read();
                System.out.println(c);
            } while (c != 'q');
        } finally {
            if (isr != null) {
                isr.close();
            }
        }
    }
}
```

### 回顾Scanner

回顾我们已经学习过的Scanner,创建Scanner对象时需要用System.in作为它的参数,Scanner从System.in取得用户输入的内容后,进一步提供了更易于我们调用的方法,如：

* next()：取得一个字符串
* hasNext()：是否还有输入
* nextInt()：将取得的字符串转换成int类型的整数
* nextFloat()：将取得的字符串转换成float型
* nextBoolean()：将取得的字符串转换成boolean型

使用Scanner非常方便,但也有不足。Scanner取得输入的依据是空格符,包括空格键、Tab键和回车键等。当按下这些键时,Scanner就会返回下一个输入。因此当你输入的内容中间包括空格时,显然使用Scanner不能完整的获得你输入的字符串。

### 文件的输入输出

文件处理最常用的两个流是FileInputStream和FileOutputStream

```java
// 对于FileInputStream,可以以文件名的字符串为参数来创建一个输入流对象去读文件
InputStream f = new FileInputStream("D:/java");
// 也可以以一个文件对象作为参数来去创建一个输入流对象去读文件,首先我们需要创建一个File文件对象
File f = new File("D:/java");
InputStream f = new FileInputStream(f);

import java.io.*;

public class fileStreamTest {

    public static void main(String args[]) {

        try {
            byte bWrite[] = {10, 20, 30, 40, 50};
            OutputStream os = new FileOutputStream("test.txt");
            for (int x = 0; x < bWrite.length; x++) {
                os.write(bWrite[x]); // writes the bytes
            }
            os.close();

            InputStream is = new FileInputStream("test.txt");
            int size = is.available();

            for (int i = 0; i < size; i++) {
                System.out.print((char) is.read() + "  ");
            }
            is.close();
        } catch (IOException e) {
            System.out.print("IOException");
        }
    }
}
```

### File

```java
import java.io.*;

File file = new File("input.txt"); //文件位于当前目录下
File file = new File("/home/user", "input.txt"); //文件位于/home/user目录下
```

file的方法主要有

| 方法 | 功能 |
| ------ | ------ |
| `exists()` | 判断文件或目录是否存在 |
| `mkdir()` | 创建目录 |
| `mkdirs()` | 创建目录以及上级目录 |
| `isFile()` | 判断是否为文件 |
| `isDirectory()` | 判断是否为目录 |
| `delete()` | 删除文件 |
| `getPath()` | 获取文件或者目录的路径 |
| `list()` | 将目录中所有文件名保存在字符串数组中返回 |
| `canRead()` | 判断文件是否可读 |
| `create()` | 创建文件 |
| `createNewFile()` | 创建文件 |
| `getAbsolutePath()` | 获取文件绝对路径 |
| `length()` | 文件的长度 |

```java
import java.io.*;

public class TestAbstract {
    public static void main(String args[]) throws IOException {
        File dir = new File("D:/java");
        File file1 = new File(dir, "fileTest001.txt");
        File file2 = new File(dir, "fileTest002.java");

        if (!dir.exists())
            dir.mkdir();
        if (!file1.exists())
            file1.createNewFile();
        if (!file2.exists())
            file2.createNewFile();

        System.out.println("file1's AbsolutePath=  " + file1.getAbsolutePath());
        System.out.println("file2's AbsolutePath=  " + file2.getAbsolutePath());

        System.out.println("file1 Canread=" + file1.canRead());
        System.out.println("file1's len= " + file1.length());

        String[] fileList = dir.list();
        System.out.println("there are " + fileList.length + " file(s) in D:/java");
    }

}
```

### 反射

反射是一种动态获取信息以及动态调用对象方法的机制。在程序运行状态中,通过反射能够知道某个类具有哪些属性和方法；能够访问某一个对象的方法和属性。具体来说,反射机制主要提供了以下功能：

* 在运行时判断任意一个对象所属的类；
* 在运行时构造任意一个类的对象；
* 在运行时判断任意一个类所具有的成员变量和方法；
* 在运行时调用任意一个对象的方法；
* 生成动态代理

```java
// 有一个类叫做reflectionTest

// 获取包名和类名
reflectionTest.getClass().getName()

```
