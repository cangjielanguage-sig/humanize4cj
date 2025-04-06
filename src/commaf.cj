package humanize4cj

import std.math.numeric.*

// BigCommaf produces a string form of the given big.Float in base 10
// with commas after every three orders of magnitude.
public func bigCommaf(v1: Decimal): String {
    var v = v1
    var buf = StringBuilder()
    if (v.sign < 0) {
        buf.append('-')
        v = -v
    }

    var comma = ','
    var parts = v.toString().split('.')
    var pos = 0
    if (parts[0].size % 3 != 0) {
        pos += parts[0].size % 3
        buf.append(parts[0][0..pos])
        buf.append(comma)
    }
    for (i in pos..parts[0].size) {
        buf.append(parts[0][i..i+3])
        buf.append(comma)
    }
    var bufStr = buf.toString()
    bufStr = bufStr[..-1]
    buf = StringBuilder(bufStr)

    if (parts.size > 1) {
        buf.append('.')
        buf.append(parts[1])
    }
    return buf.toString()
}