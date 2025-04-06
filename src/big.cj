package humanize4cj

import std.math.numeric.*

public func oomm(n1: BigInt, b: BigInt, maxmag: Int): (Float64, Int) {
    var n = n1
    var mag = 0
    var m = BigInt()
    while (n >= b) {
        (n, m) = n.divAndMod(b)
        mag++
        if (mag == maxmag && maxmag >= 0) {
            break
        }
    }
    return ((Decimal(n) + (Decimal(m) / Decimal(b))).toFloat64(), mag)
}

public func oom(n1: BigInt, b: BigInt): (Float64, Int) {
    var n = n1
    var mag = 0
    var m = BigInt()
    while (n >= b) {
        (n, m) = n.divAndMod(b)
        mag++
    }
    return ((Decimal(n) + (Decimal(m) / Decimal(b))).toFloat64(), mag)
}