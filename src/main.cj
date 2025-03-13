package humanize4cj

main(): Int64 {
    let testCases = ["123.45", "-67.89", "3.14", "abc", "1.2.3", "  -42.0  "]

    for (s in testCases) {
        try {
            let num = parseFloat(s)
            println("解析成功: ${s} -> ${num}")
        } catch (e: IllegalArgumentException) {
            println("解析失败: ${s} -> ${e.message}")
        }
    }
    return 0
}