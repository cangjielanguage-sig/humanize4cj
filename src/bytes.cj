package humanize4cj

import std.collection.*
import std.math.*
import std.unicode.*
import std.convert.*
import std.format.*

// IEC Sizes.
// kibis of bits
const Byte1: UInt64 = 1
const KiByte = Byte1 << 10
const MiByte = KiByte << 10
const GiByte = MiByte << 10
const TiByte = GiByte << 10
const PiByte = TiByte << 10
const EiByte = PiByte << 10

// SI Sizes.
const IByte: UInt64 = 1
const KByte = IByte * 1000
const MByte = KByte * 1000
const GByte = MByte * 1000
const TByte = GByte * 1000
const PByte = TByte * 1000
const EByte = PByte * 1000
let bytesSizeTable = HashMap<String, UInt64>(
    ("b", Byte1),
    ("kib", KiByte),
    ("kb", KByte),
    ("mib", MiByte),
    ("mb", MByte),
    ("gib", GiByte),
    ("gb", GByte),
    ("tib", TiByte),
    ("tb", TByte),
    ("pib", PiByte),
    ("pb", PByte),
    ("eib", EiByte),
    ("eb", EByte),
    // Without suffix
    ("", Byte1),
    ("ki", KiByte),
    ("k", KByte),
    ("mi", MiByte),
    ("m", MByte),
    ("gi", GiByte),
    ("g", GByte),
    ("ti", TiByte),
    ("t", TByte),
    ("pi", PiByte),
    ("p", PByte),
    ("ei", EiByte),
    ("e", EByte)
)

private func logn(n: Float64, b: Float64): Float64 {
    return log(n) / log(b)
}

private func humanateBytes(s: UInt64, base: Float64, sizes: ArrayList<String>): String {
    if (s < 10) {
        return "${s.toString()} B"
    }
    let e = floor(logn(Float64(s), base))
    let suffix = sizes[Int64(e)]
    let val = floor(Float64(s) / pow(base, e) * Float64(10) + 0.5) / 10.0
    var f = val.format(".0").toString()
    if (val < 10.0) {
        f = val.format(".1").toString()
    }

    return "${f} ${suffix}"
}

// Bytes produces a human readable representation of an SI size.
//
// See also: ParseBytes.
//
// Bytes(82854982) -> 83 MB
public func Bytes(s: UInt64): String {
    let sizes = ArrayList<String>("B", "kB", "MB", "GB", "TB", "PB", "EB")
    return humanateBytes(s, 1000.0, sizes)
}

// IBytes produces a human readable representation of an IEC size.
//
// See also: ParseBytes.
//
// IBytes(82854982) -> 79 MiB
public func IBytes(s: UInt64): String {
    let sizes = ArrayList("B", "KiB", "MiB", "GiB", "TiB", "PiB", "EiB")
    return humanateBytes(s, 1024.0, sizes)
}

// ParseBytes parses a string representation of bytes into the number
// of bytes it represents.
//
// See Also: Bytes, IBytes.
//
// ParseBytes("42 MB") -> 42000000, nil
// ParseBytes("42 mib") -> 44040192, nil
public func ParseBytes(s: String): (UInt64, ?Exception) {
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

    var f: Float64 = 0.0
    try {
        f = Float64.parse(num)
    } catch (err: IllegalArgumentException) {
        return (0, Some(err))
    }

    let extra = ((s[lastDigit..]).trim()).toLower()
    if (let Some(m) <- bytesSizeTable.get(extra)) {
        f *= Float64(m)
        if (f >= Float64(UInt64.Max)) {
            return (0, Exception("too large: ${s}"))
        }
        return (UInt64(f), None)
    }

    return (0, Some(Exception("unhandled size name: ${extra}")))
}

