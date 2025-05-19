package humanize4cj

import std.math.*
import std.collection.*
import std.io.*
import std.math.numeric.*
import std.format.*
// Comma produces a string form of the given number in base 10 with
// commas after every three orders of magnitude.
//
// e.g. Comma(834142) -> 834,142
public func comma(val: Int): String {
    var v = val
    var sign = ""

    // Min int64 can't be negated to a usable value, so it has to be special cased.
    if (v == Int64.Min) {
        return "-9,223,372,036,854,775,808"
    }

    if (v < 0) {
        sign = "-"
        v = -v
    }

    var parts = Array<String>(["", "", "", "", "", "", ""])
    var j = parts.size - 1

    while (v > 999) {
        parts[j] = (v % 1000).toString()
        match (parts[j].size) {
            case 2 => parts[j] = "0" + parts[j]
            case 1 => parts[j] = "00" + parts[j]
            case _ => parts[j]
        }
        v = v / 1000
        j--
    }
    parts[j] = v.toString()
    return sign + String.join(parts[j..], delimiter: ",")
}

// Commaf produces a string form of the given number in base 10 with
// commas after every three orders of magnitude.
//
// e.g. Commaf(834142.32) -> 834,142.32
public func commaf(val: Float64): String {
    var v = val
    var buf = StringBuilder()
    if (v < 0.0) {
        buf.append('-')
        v = 0.0 - v
    }

    var comma = ','

    var v1 = v.format("")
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

// CommafWithDigits works like the Commaf but limits the resulting
// string to the given number of decimal places.
//
// e.g. CommafWithDigits(834142.32, 1) -> 834,142.3
public func commafWithDigits(f: Float64, decimals: Int): String {
    return stripTrailingDigits(commaf(f), decimals)
}

// BigComma produces a string form of the given big.Int in base 10
// with commas after every three orders of magnitude.
public func bigComma(bi: Decimal): String {
    var b = bi
    var sign = ""
    if (b.sign < 0) {
        sign = "-"
        b = -b
    }

    var athousand = Decimal(1000)
    var c = b
    var (_, m) = oom(c, athousand)
    var parts = Array<String>(["", "", "", "", "", "", ""])
    var j = parts.size - 1

    var mod = Decimal(0)
    while (b >= athousand) {
        let tmp: BigInt
        (tmp, mod) = b.divAndRem(athousand)
        b = Decimal(tmp)
        parts[j] = mod.toString()
        match (parts[j].size) {
            case 2 => parts[j] = "0" + parts[j]
            case 1 => parts[j] = "00" + parts[j]
            case _ => continue
        }
        j--
    }
    parts[j] = b.toString()
    return sign + String.join(parts[j..], delimiter: ",")
}
