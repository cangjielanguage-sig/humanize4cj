package humanize4cj

import std.math.numeric.*

// BigCommaf produces a string form of the given big.Float in base 10
// with commas after every three orders of magnitude.
public func bigCommaf(val: Decimal): String {
    var v = val
    var buf = StringBuilder()
    if (v.sign < 0) {
        buf.append('-')
        v = -v
    }

    var comma = ','

    var v1 = v.toFloat64().toString()
    if (v1.contains(".")) {
        while (v1.endsWith("0")) {
            v1 = v1[..v1.size - 1] // 去掉末尾的零
        }
        if (v1.endsWith(".")) {
            v1 = v1[..v1.size - 1] // 如果只剩小数点，去掉它
        }
    }

    var parts = v1.split('.')
    var pos = 0
    if (parts[0].size % 3 != 0) {
        pos += parts[0].size % 3
        buf.append(parts[0][..pos])
        buf.append(comma)
    }
    while (pos < parts[0].size) {
        buf.append(parts[0][pos..pos + 3])
        buf.append(comma)
        pos += 3
    }
    var bufStr = buf.toString()
    bufStr = bufStr[..bufStr.size - 1]
    buf = StringBuilder(bufStr)

    if (parts.size > 1) {
        buf.append('.')
        buf.append(parts[1])
    }
    return buf.toString()
}
