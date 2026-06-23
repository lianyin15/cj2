# 设计说明文档

## 1. 项目目标

本项目使用仓颉语言实现一个可复用的复数类型。项目目标是把复数的数据表示和常用运算封装到简洁的 API 中，使调用者可以直接使用方法完成数学运算，而不需要在各处重复书写复数计算公式。

默认示例程序位于 `src/main.cj`，它会创建两个复数并演示各个核心方法的运行结果。

## 2. 模块设计

项目当前的核心数据类型是：

```text
Complex
```

`Complex` 使用 `struct` 定义，并包含两个公开只读字段：

```cj
public let real: Float64
public let imag: Float64
```

其中 `real` 表示实部，`imag` 表示虚部。字段使用 `let` 定义，因此复数对象创建后不能被修改。所有运算方法都会返回新的 `Complex` 对象，而不是修改当前对象。

这种设计有两个好处：

- 调用方不用担心某次运算改变原始复数。
- 每个方法的输入和输出更清晰，便于测试和调试。

## 3. 公开接口

| 方法 | 功能 |
| --- | --- |
| `add(other)` | 返回两个复数的和。 |
| `subtract(other)` | 返回两个复数的差。 |
| `multiply(other)` | 使用复数乘法公式返回乘积。 |
| `reciprocal()` | 返回当前复数的倒数。 |
| `divide(other)` | 通过乘以对方倒数实现复数除法。 |
| `conjugate()` | 返回当前复数的共轭复数。 |
| `absolute()` | 返回当前复数的模长。 |
| `exp()` | 返回当前复数的复指数值。 |
| `toString()` | 将复数格式化为可读字符串。 |

## 4. 核心算法

### 4.1 加法和减法

设两个复数为：

```text
z1 = a + bi
z2 = c + di
```

加法和减法分别对实部、虚部进行计算：

```text
z1 + z2 = (a + c) + (b + d)i
z1 - z2 = (a - c) + (b - d)i
```

因此 `add` 和 `subtract` 的实现都比较直接，只需要分别处理 `real` 和 `imag`。

### 4.2 乘法

复数乘法公式为：

```text
(a + bi)(c + di) = (ac - bd) + (ad + bc)i
```

代码中先把四个分量保存到局部变量：

```cj
let a = real
let b = imag
let c = other.real
let d = other.imag
```

然后根据公式构造新的复数：

```cj
Complex(a * c - b * d, b * c + a * d)
```

其中虚部 `b * c + a * d` 与公式中的 `ad + bc` 等价。

### 4.3 除法

复数除法通过倒数实现：

```text
z1 / z2 = z1 * reciprocal(z2)
```

复数倒数公式为：

```text
1 / (a + bi) = (a - bi) / (a^2 + b^2)
```

所以 `reciprocal()` 先计算分母：

```text
real * real + imag * imag
```

再返回：

```text
real / denominator - imag / denominator * i
```

如果分母为 0，说明当前复数是 `0 + 0i`，不能求倒数，程序会抛出 `IllegalArgumentException`。

### 4.4 共轭

共轭复数只改变虚部符号：

```text
a + bi -> a - bi
```

因此实现为：

```cj
Complex(real, -imag)
```

### 4.5 模长

复数模长公式为：

```text
|a + bi| = sqrt(a^2 + b^2)
```

代码使用 `std.math` 中的 `sqrt` 函数完成计算。

### 4.6 复指数

复指数使用欧拉公式：

```text
e^(a + bi) = e^a * (cos b + i sin b)
```

因此结果的实部和虚部分别是：

```text
real = exp(a) * cos(b)
imag = exp(a) * sin(b)
```

代码中先计算 `exp(real)`，再结合 `cos(imag)` 和 `sin(imag)` 构造结果。

## 5. 异常处理

项目中最主要的非法操作是对 `0 + 0i` 求倒数或除以 `0 + 0i`。判断条件是：

```text
real * real + imag * imag == 0.0
```

当该条件成立时，`reciprocal()` 会抛出异常：

```text
IllegalArgumentException("division by zero complex number")
```

由于 `divide()` 内部调用 `other.reciprocal()`，所以除法中的除零问题也会通过同一处逻辑处理。

## 6. 测试设计

测试文件位于 `src/Complex_test.cj`。文件名以 `_test.cj` 结尾，测试函数使用 `@Test` 标记，因此可以被 `cjpm test` 自动发现和执行。

测试覆盖内容包括：

- 加法和减法
- 乘法
- 倒数和除法
- 共轭
- 模长
- 复指数
- 正虚部和负虚部的字符串格式化

由于 `sqrt`、`exp`、`sin`、`cos` 等浮点计算可能存在微小误差，测试中使用 `EPSILON` 作为误差容忍范围，而不是直接比较两个浮点数是否完全相等。

## 7. 构建、运行和测试

在项目根目录执行：

```powershell
cjpm build
cjpm run
cjpm test
```

构建产物会生成在 `target/` 目录下，该目录已通过 `.gitignore` 忽略，不会提交到仓库。
