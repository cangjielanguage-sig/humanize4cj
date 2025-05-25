package humanize4cj

import std.math.*
import std.collection.*
import std.format.*
import std.convert.*

let renderFloatPrecisionMultipliers = [
    1.0,
    10.0,
    100.0,
    1000.0,
    10000.0,
    100000.0,
    1000000.0,
    10000000.0,
    100000000.0,
    1000000000.0
]
let renderFloatPrecisionRounders = [
    0.5,
    0.05,
    0.005,
    0.0005,
    0.00005,
    0.000005,
    0.0000005,
    0.00000005,
    0.000000005,
    0.0000000005
]

public func formatFloat(formatStr: String, n: Float64): String {
    let format = formatStr.toRuneArray()
    if (n.isNaN()) {
        return "NaN"
    }
    if (Float64(n) > Float64.Max) {
        return "Infinity"
    }
    if (Float64(n) < (0.0 - Float64.Max)) {
        return "-Infinity"
    }

    // default format
    var precision = 2
    var decimalStr = "."
    var thousandStr = ","
    var positiveStr = ""
    let negativeStr = "-"

    if (format.size > 0) {

        // If there is an explicit format directive,
        // then default values are these:
        precision = 9
        thousandStr = ""

        // collect indices of meaningful formatting directives
        let formatIndx = ArrayList<Int>()
        for ((i, char) in enumerate(format)) {
            if (char != r'#' && char != r'0') {
                formatIndx.append(i)
            }
        }

        if (formatIndx.size > 0) {
            // Directive at index 0:
            //   Must be a '+'
            //   Raise an error if not the case
            // index: 0123456789
            //        +0.000,000
            //        +000,000.0
            //        +0000.00
            //        +0000
            if (formatIndx[0] == 0) {
                if (format[formatIndx[0]] != r'+') {
                    throw Exception("FormatFloat(): invalid positive sign directive")
                }
                positiveStr = "+"
                formatIndx.remove(0)
            }

            // Two directives:
            //   First is thousands separator
            //   Raise an error if not followed by 3-digit
            // 0123456789
            // 0.000,000
            // 000,000.00
            if (formatIndx.size == 2) {
                if ((formatIndx[1] - formatIndx[0]) != 4) {
                    throw Exception(
                        "FormatFloat(): thousands separator directive must be followed by 3 digit-specifiers")
                }
                thousandStr = String(format[formatIndx[0]])
                formatIndx.remove(0)
            }

            // One directive:
            //   Directive is decimal separator
            //   The number of digit-specifier following the separator indicates wanted precision
            // 0123456789
            // 0.00
            // 000,0000
            if (formatIndx.size == 1) {
                decimalStr = String((format[formatIndx[0]]))
                precision = format.size - formatIndx[0] - 1
            }
        }
    }

    var n1 = n
    let signStr: String
    if (n1 >= 0.000000001) {
        signStr = positiveStr
    } else if (n1 <= -0.000000001) {
        signStr = negativeStr
        n1 = -n1
    } else {
        signStr = ""
        n1 = 0.0
    }

    // split number into integer and fractional parts
    let intf = trunc(n1 + renderFloatPrecisionRounders[precision])
    let fracf = n1 + renderFloatPrecisionRounders[precision] - intf

    // generate integer part string
    var intStr = intf.format(".0")

    // add thousand separator if required
    if (thousandStr.size > 0) {
        var i = intStr.size
        while (i > 3) {
            i -= 3
            intStr = intStr[..i] + thousandStr + intStr[i..]
        }
    }

    if (precision == 0) {
        return signStr + intStr
    }

    // generate fractional part
    var fracStr = (trunc(fracf * renderFloatPrecisionMultipliers[precision])).format(".0")
    // may need padding
    if (fracStr.size < precision) {
        fracStr = fracStr.padLeft(precision, padding: '0')
    }

    return signStr + intStr + decimalStr + fracStr
}

// FormatInteger produces a formatted number as string.
// See FormatFloat.
public func formatInteger(format: String, n: Int): String {
    return formatFloat(format, Float64(n))
}
