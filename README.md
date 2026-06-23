# cj2

cj2 是一个使用仓颉语言编写的复数计算示例项目。项目实现了不可变的 `Complex` 复数类型，支持加法、减法、乘法、除法、共轭、模长、复指数和字符串格式化输出。

## 项目简介

本项目的主要目标是把复数的基本数据和运算逻辑封装到一个清晰的结构体中。使用者只需要创建 `Complex` 对象，然后调用对应方法即可完成复数计算，不需要在业务代码中重复编写复数公式。

## 功能特性

- 使用 `real` 和 `imag` 表示复数的实部和虚部。
- 支持基础四则运算：`add`、`subtract`、`multiply`、`divide`。
- 支持常用数学操作：`reciprocal`、`conjugate`、`absolute`、`exp`。
- 实现 `ToString` 接口，提供可读的复数字符串输出。
- 提供单元测试，覆盖主要计算路径。

## 项目结构

```text
cj2/
  cjpm.toml              项目配置文件
  cjpm.lock              依赖锁定文件
  src/
    Complex.cj           复数类型实现
    Complex_test.cj      单元测试
    main.cj              示例程序入口
  doc/
    design.md            设计说明文档
```

## 构建项目

在项目根目录执行：

```powershell
cjpm build
```

## 运行示例

```powershell
cjpm run
```

示例程序会创建两个复数，并输出它们的运算结果，例如：

```text
z1 = 3.0 + 4.0i
z2 = 1.0 - 2.0i
```

## 运行测试

```powershell
cjpm test
```

测试文件为 `src/Complex_test.cj`，主要检查 `Complex` 的公开行为，包括加减乘除公式、通过倒数实现除法、模长计算、复指数计算和字符串格式化。

## 设计说明

详细设计见 [doc/design.md](doc/design.md)。
