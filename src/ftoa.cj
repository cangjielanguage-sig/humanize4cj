package humanize4cj

public func stripTrailingZeros(s: String): String {
    if (s.indexOf('.') == None) {
        return s
    }
    var offset = s.size - 1
    while (offset > 0) {
        if (Rune(s[offset]) == r'.') {
            offset--
            break
        }
        if (Rune(s[offset]) != r'0') {
            break
        }
        offset--
    }
    return s[..offset + 1]
}

public func stripTrailingDigits(s: String, digits: Int): String {
    if (let Some(v) <- s.indexOf('.')) {
        var i = v
        if (digits <= 0) {
            return s[..i]
        }
        i += 1
        if (i + digits >= s.size) {
            return s
        }
        return s[..i + digits]
        
    }
    return s
}

// Ftoa converts a float to a string with no trailing zeros.
public func ftoa(num: Float64): String {
    return stripTrailingZeros(num.toString())
}

// FtoaWithDigits converts a float to a string but limits the resulting string
// to the given number of decimal places, and no trailing zeros.
public func ftoaWithDigits(num: Float64, digits: Int): String {
    return stripTrailingZeros(stripTrailingDigits(num.toString(), digits))
}