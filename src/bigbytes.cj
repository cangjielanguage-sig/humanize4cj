package humanize4cj

import std.math.numeric.*
import std.collection.*
import std.unicode.*

var bigIECExp = BigInt(1024)

// BigByte is one byte in bit.Ints
var BigByte = BigInt(1)
// BigKiByte is 1,024 bytes in bit.Ints
var BigKiByte = BigByte * bigIECExp
// BigMiByte is 1,024 k bytes in bit.Ints
var BigMiByte = BigKiByte * bigIECExp
// BigGiByte is 1,024 m bytes in bit.Ints
var BigGiByte = BigMiByte * bigIECExp
// BigTiByte is 1,024 g bytes in bit.Ints
var BigTiByte = BigGiByte * bigIECExp
// BigPiByte is 1,024 t bytes in bit.Ints
var BigPiByte = BigTiByte * bigIECExp
// BigEiByte is 1,024 p bytes in bit.Ints
var BigEiByte = BigPiByte * bigIECExp
// BigZiByte is 1,024 e bytes in bit.Ints
var BigZiByte = BigEiByte * bigIECExp
// BigYiByte is 1,024 z bytes in bit.Ints
var BigYiByte = BigZiByte * bigIECExp
// BigRiByte is 1,024 y bytes in bit.Ints
var BigRiByte = BigYiByte * bigIECExp
// BigQiByte is 1,024 r bytes in bit.Ints
var BigQiByte = BigRiByte * bigIECExp

// BigByte is one SI byte in big.Ints
var BigByteSI = BigInt(1)
// BigKByte is 1,000 SI bytes in big.Ints
var BigKByte = BigByteSI * bigIECExp
// BigMByte is 1,000 SI k bytes in big.Ints
var BigMByte = BigKByte * bigIECExp
// BigGByte is 1,000 SI m bytes in big.Ints
var BigGByte = BigMByte * bigIECExp
// BigTByte is 1,000 SI g bytes in big.Ints
var BigTByte = BigGByte * bigIECExp
// BigPByte is 1,000 SI t bytes in big.Ints
var BigPByte = BigTByte * bigIECExp
// BigEByte is 1,000 SI p bytes in big.Ints
var BigEByte = BigPByte * bigIECExp
// BigZByte is 1,000 SI e bytes in big.Ints
var BigZByte = BigEByte * bigIECExp
// BigYByte is 1,000 SI z bytes in big.Ints
var BigYByte = BigZByte * bigIECExp
// BigRByte is 1,000 SI y bytes in big.Ints
var BigRByte = BigYByte * bigIECExp
// BigQByteSI is 1,000 SI r bytes in big.Ints
var BigQByte = BigRByte * bigIECExp

var bigBytesSizeTable = HashMap<String, BigInt>(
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

var ten = BigInt(10)

public func humanateBigBytes(s: BigInt, base: BigInt, sizes: Array<String>): String {
    if (s < ten) {
        return "${s} B"
    }
    var c = s
    var (val, mag) = oomm(c, base, sizes.size - 1)
    var suffix = sizes[mag]
    var f = "%.0f %s"
    if (val < 10.0) {
        f = "%.1f %s"
    }

    return "${val} ${suffix}"
}

// BigBytes produces a human readable representation of an SI size.
//
// See also: ParseBigBytes.
//
// BigBytes(82854982) -> 83 MB
public func bigBytes(s: BigInt): String {
    let sizes = [
        "B", "kB", "MB", "GB", "TB", "PB", "EB", "ZB", "YB", "RB", "QB"
    ]
    return humanateBigBytes(s, bigIECExp, sizes)
}

// BigIBytes produces a human readable representation of an IEC size.
//
// See also: ParseBigBytes.
//
// BigIBytes(82854982) -> 79 MiB
public func bigIBytes(s: BigInt): String {
    let sizes = [
        "B", "KiB", "MiB", "GiB", "TiB", "PiB", "EiB", "ZiB", "YiB", "RiB", "QiB"
    ]
    return humanateBigBytes(s, BigKiByte, sizes)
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

    var val = BigInt()
    try {
        val = BigInt(num)
    } catch (e: Exception) {
        throw e
    }

    var extra = s[lastDigit..]
    extra = extra.trim().toLower()
    if (let Some(m) <- bigBytesSizeTable.get(extra)) {
        val = val * m
        var rv = BigInt()
        return rv
    }
    throw Exception("unhandled size name: ${extra}")
}