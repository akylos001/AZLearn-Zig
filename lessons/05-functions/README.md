# 05 - Functions（函数）

本节学习 Zig 函数的声明、参数、返回值、调用方式、作用域、模块可见性和函数指针。

## 一、学习目标（Learning Objectives）

完成本节后，应当能够：

- 理解函数的基本概念和声明语法。
- 掌握函数参数及其类型声明。
- 掌握函数返回值和返回类型。
- 理解 `void` 无返回值函数。
- 掌握函数的定义和调用。
- 理解局部变量和函数作用域。
- 理解 `pub` 公开函数及跨文件调用。
- 掌握 `return` 提前返回。
- 初步理解函数指针（Function Pointers）。

---

## 二、函数声明（Function Declaration）

### 2.1 函数的基本概念

函数（Function）是一段具有独立职责、能够被重复调用的代码。

使用函数可以：

- 减少重复代码。
- 将复杂程序拆分为独立功能。
- 提高代码的可读性和可维护性。
- 让不同模块复用相同的功能。

Zig 使用 `fn` 关键字声明函数。

### 2.2 基本语法

```zig
fn functionName(parameters) ReturnType {
    // Function Body
}
```

语法组成：

| 组成 | 说明 |
|---|---|
| `fn` | 声明函数的关键字 |
| `functionName` | 函数名称 |
| `parameters` | 函数参数 |
| `ReturnType` | 函数返回值类型 |
| `{}` | 函数体 |
| `return` | 返回结果并结束函数 |

### 2.3 第一个函数

```zig
fn add(a: i32, b: i32) i32 {
    return a + b;
}
```

这里定义了一个加法函数：

- `add`：函数名称。
- `a`：第一个参数，类型为 `i32`。
- `b`：第二个参数，类型为 `i32`。
- `i32`：函数返回值类型。
- `return a + b`：返回两个参数相加的结果。

注意：Zig 函数必须明确声明返回类型。

---

## 三、函数参数（Function Parameters）

### 3.1 单个参数

```zig
fn square(value: i32) i32 {
    return value * value;
}
```

函数接收一个 `i32` 类型参数，返回该数值的平方。

### 3.2 多个参数

```zig
fn add(a: i32, b: i32) i32 {
    return a + b;
}

fn calculate(x: f64, y: f64, z: f64) f64 {
    return x + y + z;
}
```

多个参数使用逗号分隔，每个参数都需要声明类型。

### 3.3 不带参数

```zig
fn getAnswer() i32 {
    return 42;
}
```

函数不需要参数时，使用空括号 `()`。

### 3.4 参数的不可变性

Zig 函数参数不能直接重新赋值。

```zig
fn calculate(value: i32) i32 {
    // value = 100; // 编译错误

    const result = value * 2;
    return result;
}
```

需要修改计算结果时，可以创建新的局部变量。

### 3.5 参数传递方式

整数、浮点数等基础类型通常采用值传递。

结构体、联合体和数组等聚合类型，编译器可以根据实际情况选择复制或引用方式优化传递。

但从函数代码的角度，应当按照值语义使用参数，不应依赖编译器具体采用哪种底层传递方式。

---

## 四、返回值（Return Values）

### 4.1 返回整数

```zig
fn getInteger() i32 {
    return 100;
}
```

### 4.2 返回浮点数

```zig
fn getFloat() f64 {
    return 3.1415926;
}
```

### 4.3 返回布尔值

```zig
fn getBoolean() bool {
    return true;
}
```

### 4.4 返回字符串切片

```zig
fn getMessage() []const u8 {
    return "Hello, Zig!";
}
```

这里的 `[]const u8` 表示只读字节切片，是 Zig 中常见的字符串表示方式。

### 4.5 接收返回值

```zig
fn add(a: i32, b: i32) i32 {
    return a + b;
}

pub fn main() void {
    const result = add(10, 20);

    std.debug.print("Result: {d}\n", .{result});
}
```

输出：

```text
Result: 30
```

调用函数时，使用变量接收函数返回的结果。

---

## 五、无返回值函数（Void Functions）

### 5.1 void 的含义

`void` 是一种零位类型，表示没有有意义的数据返回。

```zig
fn sayHello() void {
    std.debug.print("Hello, Zig!\n", .{});
}
```

### 5.2 调用无返回值函数

```zig
pub fn main() void {
    sayHello();
}
```

### 5.3 带参数的无返回值函数

```zig
fn greet(name: []const u8) void {
    std.debug.print("Hello, {s}!\n", .{name});
}
```

调用：

```zig
greet("Akylos");
```

### 5.4 void 函数中的提前返回

```zig
fn check(value: i32) void {
    if (value < 0) {
        return;
    }

    std.debug.print("Value: {d}\n", .{value});
}
```

`return;` 可以直接结束一个 `void` 函数。

---

## 六、函数调用（Function Calls）

### 6.1 基本调用

```zig
fn multiply(a: i32, b: i32) i32 {
    return a * b;
}

pub fn main() void {
    const result = multiply(6, 7);

    std.debug.print("{d}\n", .{result});
}
```

输出：

```text
42
```

### 6.2 函数组合

一个函数可以调用另一个函数。

```zig
fn multiply(a: i32, b: i32) i32 {
    return a * b;
}

fn calculateArea(width: i32, height: i32) i32 {
    return multiply(width, height);
}
```

`calculateArea` 将具体的乘法计算交给 `multiply` 完成。

这种方式能够让函数各自负责独立的工作。

### 6.3 函数调用关系

```text
main()
  |
  +-- calculateArea(10, 5)
         |
         +-- multiply(10, 5)
                |
                +-- return 50
         |
         +-- return 50
  |
  +-- 接收最终结果
```

---

## 七、作用域（Scope）

### 7.1 局部作用域

函数内部声明的局部变量只能在其有效作用域内使用。

```zig
fn calculate() i32 {
    const value: i32 = 100;

    return value;
}
```

### 7.2 不同函数之间的数据隔离

```zig
fn functionA() i32 {
    const value = 100;
    return value;
}

fn functionB() i32 {
    const value = 200;
    return value;
}
```

两个函数可以各自声明同名局部变量，互不影响。

### 7.3 局部变量与返回值

```zig
fn calculate(a: i32, b: i32) i32 {
    const sum = a + b;
    const result = sum * 2;

    return result;
}
```

函数内部可以通过局部变量组织计算过程，而不必把所有表达式写在一行。

---

## 八、公开函数（Public Functions）

### 8.1 普通函数

```zig
fn add(a: i32, b: i32) i32 {
    return a + b;
}
```

没有使用 `pub` 的函数默认不对其他模块公开。

### 8.2 使用 pub 声明公开函数

```zig
pub fn add(a: i32, b: i32) i32 {
    return a + b;
}
```

`pub` 允许其他 Zig 模块访问该声明。

### 8.3 导入其他文件

假设项目中存在：

```text
05-functions/
├── main.zig
└── examples.zig
```

`examples.zig`：

```zig
pub fn add(a: i32, b: i32) i32 {
    return a + b;
}
```

`main.zig`：

```zig
const std = @import("std");
const examples = @import("examples.zig");

pub fn main() void {
    const result = examples.add(10, 20);

    std.debug.print("{d}\n", .{result});
}
```

这里：

- `@import` 用于导入其他 Zig 源文件。
- `examples` 是导入后的模块名称。
- `examples.add()` 用于调用模块中的公开函数。

### 8.4 pub 与 export 的区别

| 关键字 | 用途 |
|---|---|
| `pub` | 控制 Zig 模块之间的声明可见性 |
| `export` | 将函数或变量作为外部符号导出 |
| `extern` | 声明由外部链接器提供的符号 |

例如：

```zig
pub fn add(a: i32, b: i32) i32 {
    return a + b;
}
```

这是 Zig 模块接口。

```zig
export fn add(a: i32, b: i32) i32 {
    return a + b;
}
```

这是对外部环境导出函数符号的形式，涉及目标文件和 ABI。

注意：`pub` 和 `export` 不是同一个概念。

---

## 九、提前返回（Early Return）

提前返回用于满足条件后立即结束函数，避免不必要的嵌套。

### 9.1 基本示例

```zig
fn classify(value: i32) i32 {
    if (value > 0) {
        return 1;
    }

    if (value < 0) {
        return -1;
    }

    return 0;
}
```

返回规则：

| 输入 | 返回值 |
|---|---|
| 正数 | `1` |
| 负数 | `-1` |
| 零 | `0` |

### 9.2 简化写法

```zig
fn max(a: i32, b: i32) i32 {
    if (a > b) return a;

    return b;
}
```

合理使用提前返回可以减少代码嵌套，提高可读性。

---

## 十、函数指针（Function Pointers）

### 10.1 什么是函数指针？

函数指针是指向函数的指针，可以让程序在运行时通过指针调用指定函数。

函数指针常见用途：

- 回调函数（Callbacks）。
- 事件处理（Event Handling）。
- 算法策略选择。
- 接口和模块解耦。

### 10.2 函数指针声明

```zig
const BinaryOperation = *const fn (i32, i32) i32;
```

含义：

| 组成 | 说明 |
|---|---|
| `*` | 指针 |
| `const` | 指向的函数声明不可通过该指针修改 |
| `fn` | 函数类型 |
| `(i32, i32)` | 接收两个 i32 参数 |
| `i32` | 返回 i32 |

### 10.3 通过函数指针调用函数

```zig
fn add(a: i32, b: i32) i32 {
    return a + b;
}

fn multiply(a: i32, b: i32) i32 {
    return a * b;
}

const BinaryOperation = *const fn (i32, i32) i32;

fn calculate(
    operation: BinaryOperation,
    a: i32,
    b: i32,
) i32 {
    return operation(a, b);
}
```

调用：

```zig
const sum = calculate(add, 10, 20);
const product = calculate(multiply, 10, 20);
```

结果分别为：

```text
30
200
```

注意：函数体和函数指针是不同的概念。函数指针可以在运行时作为参数使用，而函数体本身属于编译期已知的函数声明。

本节先掌握函数指针的基本形式，复杂回调和接口设计留待后续深入学习。

---

## 十一、易错点（Common Mistakes）

### 11.1 忘记声明返回类型

错误：

```zig
fn add(a: i32, b: i32) {
    return a + b;
}
```

正确：

```zig
fn add(a: i32, b: i32) i32 {
    return a + b;
}
```

### 11.2 返回类型不匹配

错误：

```zig
fn getNumber() i32 {
    return true;
}
```

正确：

```zig
fn getNumber() i32 {
    return 100;
}
```

### 11.3 忘记使用 pub

如果其他文件需要调用某个函数，必须保证该函数对外可见。

```zig
pub fn add(a: i32, b: i32) i32 {
    return a + b;
}
```

### 11.4 忽略非 void 返回值

Zig 不允许无意中丢弃非 `void` 类型的表达式结果。

```zig
fn getNumber() i32 {
    return 100;
}

pub fn main() void {
    _ = getNumber();
}
```

使用 `_ =` 可以明确表示不需要这个结果。

---

## 十二、本节练习（Exercises）

请在 `exercises.zig` 中独立完成以下练习。

| 编号 | 练习 | 要求 |
|---|---|---|
| 01 | Multiplication | 编写两个整数相乘的函数 |
| 02 | Absolute Value | 编写整数绝对值函数 |
| 03 | Clamp | 将数值限制在指定范围内 |
| 04 | Odd Number Detection | 判断一个整数是否为奇数 |

### 练习目标

- 练习函数声明。
- 练习多个参数的使用。
- 练习不同的返回值。
- 练习条件判断和提前返回。
- 通过自动化测试验证实现结果。

---

## 十三、编译与运行（Build and Run）

在仓库根目录执行。

### 13.1 格式化代码

```bash
zig fmt lessons/05-functions/
```

### 13.2 运行主程序

```bash
zig run lessons/05-functions/main.zig
```

### 13.3 运行单元测试

```bash
zig test lessons/05-functions/exercises.zig
```

完成所有练习后，应通过全部四组测试。

---

## 十四、本节总结（Summary）

本节学习了 Zig 函数的基本组成和使用方式。

需要掌握的核心内容：

1. `fn`：声明函数。
2. 参数：定义函数接收的数据及其类型。
3. 返回值：定义函数向调用者提供的数据。
4. `void`：表示无有意义的返回数据。
5. `return`：返回结果或提前结束函数。
6. `@import`：导入其他 Zig 模块。
7. `pub`：公开模块声明。
8. `export`：向外部环境导出符号。
9. 函数指针：通过指针调用函数。

**核心思想：函数负责组织逻辑，参数负责传递数据，返回值负责传递结果，模块负责组织和复用功能。**

这是以后设计 Zig 库、系统组件和大型软件项目的重要基础。

---

## 十五、官方参考资料（References）

- Zig 0.17.1 Language Reference：
  https://ziglang.org/documentation/0.17.1/

- Functions：
  https://ziglang.org/documentation/0.17.1/#Functions

- Zig 官方下载与版本：
  https://ziglang.org/download/
