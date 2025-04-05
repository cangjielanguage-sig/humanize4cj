package humanize4cj

public func ordinal(x: Int): String {
    var suffix = "th"
    match (x % 10) {
        case 1 => 
            if (x % 100 != 11) {
                suffix = "st"
            }
        case 2 =>
            if (x % 100 != 12) {
                suffix = "nd"
            }
        case 3 =>
            if (x % 100 != 13) {
                suffix = "rd"
            }
        case _ => suffix

    }
    return x.toString() + suffix
}