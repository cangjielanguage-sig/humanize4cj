package humanize4cj

import std.collection.*
import std.math.*
/*
var siPrefixTable = map[float64]string{
	-30: "q", // quecto
	-27: "r", // ronto
	-24: "y", // yocto
	-21: "z", // zepto
	-18: "a", // atto
	-15: "f", // femto
	-12: "p", // pico
	-9:  "n", // nano
	-6:  "µ", // micro
	-3:  "m", // milli
	0:   "",
	3:   "k", // kilo
	6:   "M", // mega
	9:   "G", // giga
	12:  "T", // tera
	15:  "P", // peta
	18:  "E", // exa
	21:  "Z", // zetta
	24:  "Y", // yotta
	27:  "R", // ronna
	30:  "Q", // quetta
}
*/
var siPrefixTable = HashMap<Float64, String>(
    [
        (-30.0, "q"), // quecto
        (-27.0, "r"), // ronto
        (-24.0, "y"), // yocto
        (-21.0, "z"), // zepto
        (-18.0, "a"), // atto
        (-15.0, "f"), // femto
        (-12.0, "p"), // pico
        (-9.0, "n"),  // nano
        (-6.0, "µ"),  // micro
        (-3.0, "m"),  // milli
        (0.0, ""),    //
        (3.0, "k"),   // kilo
        (6.0, "M"),   // mega
        (9.0, "G"),   // giga
        (12.0, "T"),  // tera
        (15.0, "P"),  // peta
        (18.0, "E"),  // exa
        (21.0, "Z"),  // zetta
        (24.0, "Y"),  // yotta
        (27.0, "R"),  // ronna
        (30.0, "Q")   // quetta
    ]
)

var revSIPrefixTable = revfmap(siPrefixTable)

// revfmap reverses the map and precomputes the power multiplier
public func revfmap(input: HashMap<Float64, String>): HashMap<String, Float64> {
    var rv = HashMap<String, Float64>()
    for ((k, v) in input) {
        rv[v] = pow(10.0, k)
    }
    return rv
}