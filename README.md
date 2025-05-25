<div align="center">
<img alt="" src="https://raw.gitcode.com/naxida/cjnum/attachment/uploads/0454254b-8d77-4615-bf1c-ba30a7ad44f4/cjnum.jpg" />
</div>

<p></p>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v0.1.0-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.53.13-brightgreen" style="display: inline-block;" />
<!-- <img alt="" src="https://img.shields.io/badge/cjcov-1.0%25-brightgreen" style="display: inline-block;" /> -->
<img alt="" src="https://img.shields.io/badge/state-孵化-brightgreen" style="display: inline-block;" />
<!-- <img alt="" src="https://img.shields.io/badge/domain-HOS/Cloud-brightgreen" style="display: inline-block;" /> -->
</p>

<p></p>

<div align="center">
<img alt="" src="https://raw.gitcode.com/Cangjie-SIG/cjgrapht/attachment/uploads/f9ffe377-e653-4fa3-b03e-e6ade35594a3/MEGAPROJECT.jpg" />
</div>

<p></p>

## <img alt="" src="./doc/readme-image/readme-icon-introduction.png" style="display: inline-block;" width=3%/> 1 介绍

### 1.1 项目特性

1. 这是一个用于 Cangjie 语言的数值美化库，有一些功能用于帮助人们更直观地理解时间与大小的概念。

2. 本项目基于 go 版本的 go-humanize(https://github.com/dustin/go-humanize)进行开发和改进，原项目是一个用于数值美化的开源库。本项目对其进行了移植，以适应仓颉环境的需求。

### 1.2 项目计划

1. 逐步实现更多的数值美化易读功能。

### 1.3 已实现的功能

- 文件大小智能转换（MB/MiB自动适配）
- 时间相对描述（支持中英双语）
- 数字序数转换（多语言规则引擎）
- 金融级逗号格式化（支持负数处理）
- 浮点数优化输出（自动去除尾部零）
- 科学计数法转换（SI单位智能匹配）

## <img alt="" src="./doc/readme-image/readme-icon-framework.png" style="display: inline-block;" width=3%/> 2 架构

### 2.1 项目结构

```shell
.
├── CHANGELOG.md
├── LICENSE
├── README.md
├── cjpm.toml
└── src
    ├── big.cj
    ├── bigbytes.cj
    ├── bytes.cj
    ├── comma.cj
    ├── commaf.cj
    ├── english
    │   ├── words.cj
    │   └── words_test.cj
    ├── ftoa.cj
    ├── humanize.cj
    ├── number.cj
    ├── ordinals.cj
    └── si.cj
```

### 2.1 编译构建（Win/Linux/Mac）

```shell
cjpm build
```

### 2.2 功能示例
#### 2.2.1 Sizes
这样就能让你将诸如`82854982`这样的数字转换为有用的字符串，比如`83 MB`或者`79 MiB`（你可以选择其中任何一个）。

举例:

```cangjie
print("That file is ${humanize4cj.bytes(82854982)}.") // That file is 83 MB.
```

#### 2.2.2 Times
这能让您将一个 `std.time.Time` 类型的数据以相对的方式呈现出来。
例如，`12 seconds ago`或者`3 days from now`。

举例：
```cangjie
print("This was touched ${humanize4cj.time(someTimeInstance)}.") // This was touched 7 hours ago.
```

#### 2.2.3 Ordinals
能够对序数进行标注

    0 -> 0th
    1 -> 1st
    2 -> 2nd
    3 -> 3rd
    4 -> 4th
    [...]

举例：
```cangjie
print("You're my ${humanize4cj.ordinal(193)} best friend.") // You are my 193rd best friend.
```

#### 2.2.4 Commas
想在数字中插入逗号吗？随您所愿。

    0 -> 0
    100 -> 100
    1000 -> 1,000
    1000000000 -> 1,000,000,000
    -100000 -> -100,000

举例：
```cangjie
print("You owe ${humanize4cj.comma(6582491)}.\n") // You owe $6,582,491.
```

#### 2.2.5 Ftoa
更精简的浮点数格式化函数，可去除尾部的零。

    0 -> 0th
    1 -> 1st
    2 -> 2nd
    3 -> 3rd
    4 -> 4th
    [...]

举例：
```cangjie
print(2.24)                // 2.240000
print("%${humanize4cj.ftoa(2.24)}") // 2.24
print(2.0)                 // 2.000000
print("${humanize.ftoa(2.0)}")  // 2
```

#### 2.2.6 SI notation
使用[SI notation][sinotation]格式化数字。

举例：
```cangjie
humanize4cj.si(0.00000000223, "M") // 2.23 nM
```

#### 2.2.7 English-specific functions
以下功能位于`humanize4cj/src/english`子包中。

#### 2.2.8 Plurals
简单英语复数形式的构成。

举例：
```cangjie
english.pluralWord(1, "object", "") // object
english.pluralWord(42, "object", "") // objects
english.pluralWord(2, "bus", "") // buses
english.pluralWord(99, "locus", "loci") // loci

english.plural(1, "object", "") // 1 object
english.plural(42, "object", "") // 42 objects
english.plural(2, "bus", "") // 2 buses
english.plural(99, "locus", "loci") // 99 loci
```

#### 2.2.9 Word series
用连词格式化逗号分隔的单词列表

举例：
```cangjie
english.wordSeries(["foo"], "and") // foo
english.wordSeries(["foo", "bar"], "and") // foo and bar
english.wordSeries(["foo", "bar", "baz"], "and") // foo, bar and baz

english.oxfordWordSeries(["foo", "bar", "baz"], "and") // foo, bar, and baz
```

## <img alt="" src="./doc/readme-image/readme-icon-contribute.png" style="display: inline-block;" width=3%/> 3 参与贡献

本项目由 [SIGCANGJIE / 仓颉兴趣组](https://gitcode.com/SIGCANGJIE) 实现并维护。技术支持和意见反馈请提Issue。

本项目基于  Apache License 2.0，欢迎给我们提交PR，欢迎参与任何形式的贡献。

本项目committer：[@2302_80328501](https://gitcode.com/2302_80328501)

This project is supervised by [@zhangyin_gitcode](https://gitcode.com/zhangyin_gitcode) (HUAWEI Developer Advocate).

![](https://raw.gitcode.com/SIGCANGJIE/homepage/attachment/uploads/9b648c07-efc2-4eb3-b02f-eab18c77beea/devadvocate.png)

[odisc]: https://groups.google.com/d/topic/golang-nuts/l8NhI74jl-4/discussion
[sinotation]: http://en.wikipedia.org/wiki/Metric_prefix