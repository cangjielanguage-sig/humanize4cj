package humanize4cj

import std.collection.*
import std.math.*
import std.unicode.*

// IEC Sizes.
// kibis of bits
const Byte: UInt64 = 1 << 10
const KiByte = Byte << 10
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

let bytesSizeTable = HashMap<String, UInt64> (
    ("b",   Byte),
	("kib", KiByte),
	("kb",  KByte),
	("mib", MiByte),
	("mb",  MByte),
	("gib", GiByte),
	("gb",  GByte),
	("tib", TiByte),
	("tb",  TByte),
	("pib", PiByte),
	("pb",  PByte),
	("eib", EiByte),
	("eb",  EByte),
	// Without suffix
	("",   Byte),
	("ki", KiByte),
	("k",  KByte),
	("mi", MiByte),
	("m",  MByte),
	("gi", GiByte),
	("g",  GByte),
	("ti", TiByte),
	("t",  TByte),
	("pi", PiByte),
	("p",  PByte),
	("ei", EiByte),
	("e",  EByte)
)

func logn(n: Float64, b: Float64): Float64 {
	return log(n) / log(b)
}

func humanateBytes(s: UInt64, base: Float64, sizes: ArrayList<String>): String {
	if (s < 10) {
		return "${s.toString()} B"
	}
    let e = floor(logn(Float64(s), base))
	let suffix = sizes[Int64(e)]
	let val = Int64(floor(Float64(s)/pow(base, e)*Float64(10)+0.5)) / 10
	var f = s.toString()
	if (val < 10) {
		f = "${s.toString()}.0"
	}

	return "${f}${val}${suffix}"
}

// Bytes produces a human readable representation of an SI size.
//
// See also: ParseBytes.
//
// Bytes(82854982) -> 83 MB
func Bytes(s: UInt64): String {
	let sizes = ArrayList<String>("B", "kB", "MB", "GB", "TB", "PB", "EB")
	return humanateBytes(s, 1000.0, sizes)
}

// IBytes produces a human readable representation of an IEC size.
//
// See also: ParseBytes.
//
// IBytes(82854982) -> 79 MiB
func IBytes(s: UInt64): String {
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
func ParseBytes(s: String): (UInt64, Error) {
	var lastDigit = 0
	var hasComma = false
	for (r in s) {
		if (isNumber(r) || r == '.' || r == ',') {
			break
		}
		if (r == ',') {
			hasComma = true
		}
		lastDigit++
	}

	num = s[:lastDigit]
	if hasComma {
		num = strings.Replace(num, ",", "", -1)
	}

	f, err := strconv.ParseFloat(num, 64)
	if err != nil {
		return 0, err
	}

	extra := strings.ToLower(strings.TrimSpace(s[lastDigit:]))
	if m, ok := bytesSizeTable[extra]; ok {
		f *= float64(m)
		if f >= math.MaxUint64 {
			return 0, fmt.Errorf("too large: %v", s)
		}
		return uint64(f), nil
	}

	return 0, fmt.Errorf("unhandled size name: %v", extra)
}