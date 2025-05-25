# humanize4cj 库

### 介绍

humanize4cj是一个数据格式化工具库，提供"人性化"显示的功能,用于将数值、时间等信息转换为容易阅读的形式。

### 1 主要接口

#### 1.1 bytes
```cangjie
/**
 * 将字节数格式化为SI单位字符串 (如 "1.5 GB")
 * @param s 字节数（64位无符号整数）
 * @return 格式化后的字符串，如 "83 MB"
 */
public func bytes(s: UInt64): String

/**
 * 将字节数格式化为IEC单位字符串 (如 "1.5 GiB")
 * @param s 字节数（64位无符号整数） 
 * @return 格式化后的字符串，如 "79 MiB"
 */
public func iBytes(s: UInt64): String

/**
 * 解析人类可读的字节字符串为数值
 * @param s 支持格式如 "42 MB" 或 "42 mib"
 * @return 解析出的字节数
 */
public func parseBytes(s: String): UInt64
```

#### 1.2 bigbytes
```cangjie
/**
 * 大数版本SI单位格式化（支持YB以上单位）
 * @param s 字节数（高精度十进制数）
 * @return 格式化字符串，如 "5.2 QB"
 */
public func bigBytes(s: Decimal): String

/**
 * 大数版本IEC单位格式化（支持YiB以上单位）
 * @param s 字节数（高精度十进制数）
 * @return 格式化字符串，如 "3.8 QiB" 
 */
public func bigIBytes(s: Decimal): String

/**
 * 解析大数字节字符串
 * @param s 支持格式如 "42 EB" 或 "42 EiB"
 * @return 解析出的大整数
 */
public func parseBigBytes(s: String): BigInt
```

#### 1.3 comma
```cangjie
/**
 * 为整数添加千位分隔符
 * @param val 整数值
 * @return 如 "1,234,567"
 */
public func comma(val: Int): String

/**
 * 为浮点数添加千位分隔符（自动保留2位小数）
 * @param val 浮点数值
 * @return 如 "1,234.56"
 */
public func commaf(val: Float64): String

/**
 * 控制小数位数的千位分隔格式化
 * @param f 浮点数值
 * @param decimals 保留小数位数
 * @return 如 "1,234.5678"
 */
public func commafWithDigits(f: Float64, decimals: Int): String

/**
 * 大整数千位分隔格式化
 * @param bi 大整数值
 * @return 如 "12,345,678,901,234,567"
 */
public func bigComma(bi: BigInt): String
```

#### 1.4 commaf
```cangjie
/**
 * 高精度十进制数千位分隔格式化
 * @param val 十进制数值
 * @return 如 "123,456,789.123456789"
 */
public func bigCommaf(val: Decimal): String
```

#### 1.5 ftoa
```cangjie
/**
 * 移除字符串数字尾部多余小数位
 * @param s 原始字符串
 * @param digits 保留位数
 * @return 如 "3.1400" → "3.14"（digits=2）
 */
public func stripTrailingDigits(s: String, digits: Int): String

/**
 * 浮点数转字符串（智能去除无效零）
 * @param num 浮点数值
 * @return 如 3.0 → "3", 3.14 → "3.14"
 */
public func ftoa(num: Float64): String

/**
 * 控制小数位数的浮点转字符串
 * @param num 浮点数值
 * @param digits 精确小数位数
 * @return 如 3.14159 → "3.14"（digits=2）
 */
public func ftoaWithDigits(num: Float64, digits: Int): String
```

#### 1.6 number
```cangjie
/**
 * 按格式字符串格式化浮点数
 * @param formatStr 格式规范（如 "%.2f"）
 * @param n 浮点数值
 * @return 格式化后的字符串
 */
public func formatFloat(formatStr: String, n: Float64): String

/**
 * 按格式字符串格式化整数
 * @param format 格式规范（如 "%04d"）
 * @param n 整数值
 * @return 如 42 → "0042"（format="%04d"）
 */
public func formatInteger(format: String, n: Int): String
```

#### 1.7 ordinal
```cangjie
/**
 * 生成序数词后缀
 * @param x 数字
 * @return 如 1 → "st", 2 → "nd", 3 → "rd"
 */
public func ordinal(x: Int): String
```

#### 1.9 si
```cangjie
/**
 * SI单位系统格式化
 * @param input 输入值
 * @param unit 基础单位（如 "W" 会生成 "kW"、"MW"）
 * @return 如 1500 → "1.5 kW"
 */
public func si(input: Float64, unit: String): String

/**
 * 控制小数位数的SI格式化
 * @param input 输入值
 * @param decimals 小数位数
 * @param unit 基础单位
 * @return 如 1234 → "1.23 k"（decimals=2）
 */
public func siWithDigits(input: Float64, decimals: Int, unit: String): String

/**
 * 解析SI单位字符串
 * @param input 如 "1.5k" 或 "3.2M"
 * @return (数值, 单位) 元组
 * @throws 当解析失败时抛出异常
 */
public func parseSI(input: String): (Float64, String)
```

#### 1.10 times
```cangjie
/**
 * 计算相对时间描述
 * @param then 过去的时间点
 * @return 如 "3小时前"
 */
public func time(then: DateTime): String

/**
 * 生成两个时间的相对时间描述
 * @param a 时间点A
 * @param b 时间点B
 * @param albl A的标签（如 "ago"）
 * @param blbl B的标签（如 "later"）
 * @return 如 "2天前" 或 "3小时后"
 */
public func relTime(a: DateTime, b: DateTime, albl: String, blbl: String)

/**
 * 自定义时间间隔描述
 * @param magnitudes 时间单位配置（如年/月/日）
 * @return 如 "1年2个月3天"
 */
public func customRelTime(a: DateTime, b: DateTime, albl: String, blbl: String, magnitudes: ArrayList<RelTimeMagnitude>): String
```

#### 1.11 words
```cangjie
/**
 * 智能选择单复数形式
 * @param quantity 数量
 * @param singular 单数形式
 * @param plural 复数形式
 * @return 如 (1, "box") → "box", (2, "box") → "boxes"
 */
public func pluralWord(quantity: Int, singular: String, plural: String): String

/**
 * 带数量的单复数格式化
 * @return 如 (1, "box") → "1 box", (2, "box") → "2 boxes" 
 */
public func plural(quantity: Int, singular: String, plural: String): String

/**
 * 将单词列表连接为自然语言序列
 * @param words 单词列表
 * @param conjunction 连接词（如 "and"）
 * @return 如 ["A","B","C"] → "A, B and C"
 */
public func wordSeries(words: Array<String>, conjunction: String): String

/**
 * 牛津式单词序列连接（带序列测试）
 */
public func oxfordWordSeriesTest(words: Array<String>, conjunction: String): String
```