# 03 — 数据类型（Data Types）

## 学习目标

- 理解 Zig 数据类型的基本概念
- 掌握有符号整数和无符号整数
- 掌握浮点数与布尔类型
- 理解字符串在 Zig 中的表示方式
- 掌握数组的基本定义和使用
- 理解 Zig 的显式类型转换
- 理解类型推导与编译期数值类型

## 学习内容

### 01. 整数类型（Integer）

- 有符号整数：`i8`、`i16`、`i32`、`i64`、`i128`
- 无符号整数：`u8`、`u16`、`u32`、`u64`、`u128`
- 平台相关整数：`usize`、`isize`
- 整数范围与位数

### 02. 浮点数（Floating-point）

- `f16`
- `f32`
- `f64`
- `f80`
- `f128`

### 03. 布尔类型（Boolean）

- `bool`
- `true`
- `false`
- `and`
- `or`
- `!`

### 04. 字符串（String）

- 字符串字面量
- `[]const u8`
- UTF-8
- 字符串长度 `.len`

### 05. 数组（Array）

- 固定长度数组
- 数组声明
- 数组元素访问
- 数组长度
- 数组元素修改

### 06. 类型转换（Type Conversion）

- `@as`
- `@intCast`
- `@floatCast`
- `@floatFromInt`
- `@intFromFloat`

### 07. 类型推导（Type Inference）

- 类型推导
- `comptime_int`
- `comptime_float`

## 学习文件

| 文件 | 内容 |
|---|---|
| `README.md` | 本节学习目标、知识点与学习记录 |
| `main.zig` | 本节主要代码与阶段性实践 |
| `examples.zig` | 数据类型示例代码 |
| `exercises.zig` | 独立练习与实践 |

## 学习原则

- 理解每一种类型的实际用途
- 编写代码并通过编译验证
- 观察编译错误并理解原因
- 独立完成练习
- 不依赖复制代码完成学习

## 学习环境

- Zig 0.17.1
- mac book pro M5pro
