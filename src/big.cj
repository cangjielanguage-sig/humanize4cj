package humanize4cj

import std.math.numeric.*

public func oomm(n1: Decimal, b: Decimal, maxmag: Int): (Float64, Int) {
    var n = n1
    var mag = 0
    var m = Decimal(0)
    while (n >= b) {
        var tmp: BigInt
        (tmp, m) = n.divAndRem(b)
        n = Decimal(tmp)
        mag++
        if (mag == maxmag && maxmag >= 0) {
            break
        }
    }
    return ((n + (m / b)).toFloat64(), mag)
}

public func oom(n1: BigInt, b: BigInt): (Float64, Int) {
    var n = n1
    var mag = 0
    var m = BigInt(0)
    while (n >= b) {
        (n, m) = n.divAndMod(b)
        mag++
    }
    return ((Decimal(n) + (Decimal(m) / Decimal(b))).toFloat64(), mag)
}
