package humanize4cj

import std.collection.*
import std.math.*
import std.regex.*
import std.convert.*

let siPrefixTable = HashMap<Float64, String>(
    [
        (-30.0, "q"), // quecto
        (-27.0, "r"), // ronto
        (-24.0, "y"), // yocto
        (-21.0, "z"), // zepto
        (-18.0, "a"), // atto
        (-15.0, "f"), // femto
        (-12.0, "p"), // pico
        (-9.0, "n"), // nano
        (-6.0, "μ"), // micro
        (-3.0, "m"), // milli
        (0.0, ""), //
        (3.0, "k"), // kilo
        (6.0, "M"), // mega
        (9.0, "G"), // giga
        (12.0, "T"), // tera
        (15.0, "P"), // peta
        (18.0, "E"), // exa
        (21.0, "Z"), // zetta
        (24.0, "Y"), // yotta
        (27.0, "R"), // ronna
        (30.0, "Q") // quetta
    ]
)
let revSIPrefixTable = revfmap(siPrefixTable)

// revfmap reverses the map and precomputes the power multiplier
private func revfmap(input: HashMap<Float64, String>): HashMap<String, Float64> {
    let rv = HashMap<String, Float64>()
    for ((k, v) in input) {
        rv[v] = pow(10.0, k)
    }
    return rv
}

var riParseRegex = Regex("")

public func Init() {
    var ri = "^([\\-0-9.]+)\\s?(["
    for ((_, v) in siPrefixTable) {
        ri += v
    }
    ri += ']?)(.*)'

    riParseRegex = Regex(ri)
}

// ComputeSI finds the most appropriate SI prefix for the given number
// and returns the prefix along with the value adjusted to be within
// that prefix.
//
// See also: SI, ParseSI.
//
// e.g. ComputeSI(2.2345e-12) -> (2.2345, "p")
private func computeSI(input: Float64): (Float64, String) {
    if (input == 0.0) {
        return (0.0, "")
    }
    let mag = abs(input)
    var exponent = floor(log10(mag))
    exponent = floor(exponent / 3.0) * 3.0

    var value = mag / pow(10.0, exponent)

    // Handle special case where value is exactly 1000.0
    // Should return 1 M instead of 1000 k
    if (value == 1000.0) {
        exponent += 3.0
        value = mag / pow(10.0, exponent)
    }

    if (input > 0.0) {
        value = abs(value)
    } else {
        value = -abs(value)
    }

    let prefix = siPrefixTable[exponent]
    return (value, prefix)
}

// SI returns a string with default formatting.
//
// SI uses Ftoa to format float value, removing trailing zeros.
//
// See also: ComputeSI, ParseSI.
//
// e.g. SI(1000000, "B") -> 1 MB
// e.g. SI(2.2345e-12, "F") -> 2.2345 pF
public func si(input: Float64, unit: String): String {
    let (value, prefix) = computeSI(input)
    return ftoa(value) + " " + prefix + unit
}

// SIWithDigits works like SI but limits the resulting string to the
// given number of decimal places.
//
// e.g. SIWithDigits(1000000, 0, "B") -> 1 MB
// e.g. SIWithDigits(2.2345e-12, 2, "F") -> 2.23 pF
public func siWithDigits(input: Float64, decimals: Int, unit: String): String {
    let (value, prefix) = computeSI(input)
    return ftoaWithDigits(value, decimals) + " " + prefix + unit
}

let errInvalid = Exception("Invalid input")

// ParseSI parses an SI string back into the number and unit.
//
// See also: SI, ComputeSI.
//
// e.g. ParseSI("2.2345 pF") -> (2.2345e-12, "F", nil)
public func parseSI(input: String): (Float64, String) {
    Init()
    try {
        let found = riParseRegex.matcher(input).find().getOrThrow()
        if (found.groupNumber() != 3) {
            throw errInvalid
        }
        let tmp = input.toRuneArray()
        let unit = tmp[found.matchPosition(3).start].toString()
        let base = Float64.parse(found.matchStr(1))
        if (found.matchPosition(2).start == found.matchPosition(2).end) {
            return (base, unit)
        }
        let mag = revSIPrefixTable[tmp[found.matchPosition(2).start].toString()]
        return (base * mag, unit)
    } catch (e: Exception) {
        throw e
    }
}
