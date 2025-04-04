package humanize4cj 

import std.math.*
import std.collection.*

var renderFloatPrecisionMultipliers = [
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

var renderFloatPrecisionRounders = [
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

public func formatFloat(format: String, n: Float64): String {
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
    var negativeStr = "-"

    if (format.size > 0) {

        // If there is an explicit format directive,
        // then default values are these:
        precision = 9
        thousandStr = ""

        // collect indices of meaningful formatting directives
        var formatIndx = ArrayList<Int>()
        for ((i, char) in enumerate(format)) {
            if (Rune(char) != r'#' && Rune(char) != r'0') {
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
                if (Rune(format[formatIndx[0]]) != r'+') {
                    return "FormatFloat(): invalid positive sign directive"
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
                    return "FormatFloat(): thousands separator directive must be followed by 3 digit-specifiers"
                }
                thousandStr = String(Rune((format[formatIndx[0]])))
                formatIndx.remove(0)
            }

            // One directive:
            //   Directive is decimal separator
            //   The number of digit-specifier following the separator indicates wanted precision
            // 0123456789
            // 0.00
            // 000,0000
            if (formatIndx.size == 1) {
                decimalStr = String(Rune((format[formatIndx[0]])))
                precision = format.size - formatIndx[0] - 1
            }
        }
    }
    return ""
}

// FormatInteger produces a formatted number as string.
// See FormatFloat.
public func formatInteger(format: String, n: Int): String {
	return formatFloat(format, Float64(n))
}
