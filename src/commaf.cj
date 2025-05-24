package humanize4cj

import std.math.numeric.*
import std.format.*

public func trimTrailingZeros(s: String): String {
    if (s.indexOf('.') == None) {
        return s
    }
    var offset = s.size - 1
    while (offset > 0) {
        if (Rune(s[offset]) == r'.') {
            offset--
            break
        }
        if (Rune(s[offset]) != r'0') {
            break
        }
        offset--
    }
    return s[..offset + 1]
}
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

    var v1 = v.toString()
    v1 = trimTrailingZeros(v1)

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
