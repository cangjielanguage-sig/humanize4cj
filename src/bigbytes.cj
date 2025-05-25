package humanize4cj

import std.math.numeric.*
import std.collection.*
import std.unicode.*
import std.format.*

let bigIECExp = Decimal(1024)

// BigByte is one byte in bit.Ints
let BigByte = Decimal(1)
// BigKiByte is 1,024 bytes in bit.Ints
let BigKiByte = BigByte * bigIECExp
// BigMiByte is 1,024 k bytes in bit.Ints
let BigMiByte = BigKiByte * bigIECExp
// BigGiByte is 1,024 m bytes in bit.Ints
let BigGiByte = BigMiByte * bigIECExp
// BigTiByte is 1,024 g bytes in bit.Ints
let BigTiByte = BigGiByte * bigIECExp
// BigPiByte is 1,024 t bytes in bit.Ints
let BigPiByte = BigTiByte * bigIECExp
// BigEiByte is 1,024 p bytes in bit.Ints
let BigEiByte = BigPiByte * bigIECExp
// BigZiByte is 1,024 e bytes in bit.Ints
let BigZiByte = BigEiByte * bigIECExp
// BigYiByte is 1,024 z bytes in bit.Ints
let BigYiByte = BigZiByte * bigIECExp
// BigRiByte is 1,024 y bytes in bit.Ints
let BigRiByte = BigYiByte * bigIECExp
// BigQiByte is 1,024 r bytes in bit.Ints
let BigQiByte = BigRiByte * bigIECExp
let bigSIExp = Decimal(1000)

// BigSIByte is one SI byte in bit.Ints
let BigSIByte = Decimal(1)
// BigKByte is 1,000 SI bytes in bit.Ints
let BigKByte = BigSIByte * bigSIExp
// BigMByte is 1,000 SI k bytes in bit.Ints
let BigMByte = BigKByte * bigSIExp
// BigGByte is 1,000 SI m bytes in bit.Ints
let BigGByte = BigMByte * bigSIExp
// BigTByte is 1,000 SI g bytes in bit.Ints
let BigTByte = BigGByte * bigSIExp
// BigPByte is 1,000 SI t bytes in bit.Ints
let BigPByte = BigTByte * bigSIExp
// BigEByte is 1,000 SI p bytes in bit.Ints
let BigEByte = BigPByte * bigSIExp
// BigZByte is 1,000 SI e bytes in bit.Ints
let BigZByte = BigEByte * bigSIExp
// BigYByte is 1,000 SI z bytes in bit.Ints
let BigYByte = BigZByte * bigSIExp
// BigRByte is 1,000 SI y bytes in bit.Ints
let BigRByte = BigYByte * bigSIExp
// BigQByte is 1,000 SI r bytes in bit.Ints
let BigQByte = BigRByte * bigSIExp
let bigBytesSizeTable = HashMap<String, Decimal>(
    [
        ("b", BigByte),
        ("kib", BigKiByte),
        ("kb", BigKByte),
        ("mib", BigMiByte),
        ("mb", BigMByte),
        ("gib", BigGiByte),
        ("gb", BigGByte),
        ("tib", BigTiByte),
        ("tb", BigTByte),
        ("pib", BigPiByte),
        ("pb", BigPByte),
        ("eib", BigEiByte),
        ("eb", BigEByte),
        ("zib", BigZiByte),
        ("zb", BigZByte),
        ("yib", BigYiByte),
        ("yb", BigYByte),
        ("rib", BigRiByte),
        ("rb", BigRByte),
        ("qib", BigQiByte),
        ("qb", BigQByte),
        // Without suffix
        ("", BigByte),
        ("ki", BigKiByte),
        ("k", BigKByte),
        ("mi", BigMiByte),
        ("m", BigMByte),
        ("gi", BigGiByte),
        ("g", BigGByte),
        ("ti", BigTiByte),
        ("t", BigTByte),
        ("pi", BigPiByte),
        ("p", BigPByte),
        ("ei", BigEiByte),
        ("e", BigEByte),
        ("z", BigZByte),
        ("zi", BigZiByte),
        ("y", BigYByte),
        ("yi", BigYiByte),
        ("r", BigRByte),
        ("ri", BigRiByte),
        ("q", BigQByte),
        ("qi", BigQiByte)
    ]
)
let ten = Decimal(10)

private func humanateBigBytes(s: Decimal, base: Decimal, sizes: Array<String>): String {
    if (s < ten) {
        return "${s} B"
    }
    let c = s
    let (val, mag) = oomm(c, base, sizes.size - 1)
    let suffix = sizes[mag]
    var f = val.format(".0").toString()
    if (val < 10.0) {
        f = val.format(".1").toString()
    }

    return "${f} ${suffix}"
}

// BigBytes produces a human readable representation of an SI size.
//
// See also: ParseBigBytes.
//
// BigBytes(82854982) -> 83 MB
public func bigBytes(s: Decimal): String {
    let sizes = ["B", "kB", "MB", "GB", "TB", "PB", "EB", "ZB", "YB", "RB", "QB"]
    return humanateBigBytes(s, bigSIExp, sizes)
}

// BigIBytes produces a human readable representation of an IEC size.
//
// See also: ParseBigBytes.
//
// BigIBytes(82854982) -> 79 MiB
public func bigIBytes(s: Decimal): String {
    let sizes = ["B", "KiB", "MiB", "GiB", "TiB", "PiB", "EiB", "ZiB", "YiB", "RiB", "QiB"]
    return humanateBigBytes(s, bigIECExp, sizes)
}

// ParseBigBytes parses a string representation of bytes into the number
// of bytes it represents.
//
// See also: BigBytes, BigIBytes.
//
// ParseBigBytes("42 MB") -> 42000000, nil
// ParseBigBytes("42 mib") -> 44040192, nil
public func parseBigBytes(s: String): BigInt {
    var lastDigit = 0
    var hasComma = false
    for (r in s) {
        let c = Rune(r)
        if (!(c.isNumber() || c == r'.' || c == r',')) {
            break
        }
        if (c == r',') {
            hasComma = true
        }
        lastDigit++
    }

    var num = s[..lastDigit]
    if (hasComma) {
        num = num.replace(",", "")
    }

    var val = Decimal(0)
    try {
        val = Decimal(num)
    } catch (e: Exception) {
        throw e
    }

    var extra = s[lastDigit..]
    extra = extra.trim().toLower()
    if (let Some(m) <- bigBytesSizeTable.get(extra)) {
        val = val * m
        return val.toBigInt()
    }
    throw Exception("unhandled size name: ${extra}")
}
