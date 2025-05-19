package humanize4cj.english

import std.collection.*
import humanize4cj.*
import std.core.*

// These are included because they are common technical terms.
var specialPlurals = HashMap<String, String>(
    [
        ("index", "indices"),
        ("matrix", "matrices"),
        ("vertex", "vertices")
    ]
)

var sibilantEndings = ArrayList<String>(["s","sh","tch","x"])

var isVowel = HashMap<Byte, Bool>(
    [
        (65, true), (69, true), (73, true), (79, true), (85, true),
        (97, true), (101, true), (105, true), (111, true), (117, true)
    ]
)

// PluralWord builds the plural form of an English word.
// The simple English rules of regular pluralization will be used
// if the plural form is an empty string (i.e. not explicitly given).
// The special cases are not guaranteed to work for strings outside ASCII.
public func pluralWord(quantity: Int, singular: String, plural: String): String {
    if (quantity == 1) {
        return singular
    }
    if (!plural.isEmpty()) {
        return plural
    }
    if (let Some(specialPlural) <- specialPlurals.get(singular)) {
        return specialPlural
    }

    // We need to guess what the English plural might be.  Keep this
    // function simple!  It doesn't need to know about every possiblity;
    // only regular rules and the most common special cases.
    //
    // Reference: http://en.wikipedia.org/wiki/English_plural

    for (ending in sibilantEndings) {
        if (singular.contains(ending)) {
            return singular + "es"
        }
    }
    
    let l = singular.size
    if (l >= 2 && Rune(singular[l-1]) == r'o' && isVowel.get(singular[l-2]).isNone()) {
        return singular + "es"
    }
    
    if (l >= 2 && Rune(singular[l-1]) == r'y' && isVowel.get(singular[l-2]).isNone()) {
        return singular[0..l-1] + "ies"
    }

    return singular + "s"
}

// Plural formats an integer and a string into a single pluralized string.
// The simple English rules of regular pluralization will be used
// if the plural form is an empty string (i.e. not explicitly given).
public func plural(quantity: Int, singular: String, plural: String): String {
    return comma(Int64(quantity)) + " " + pluralWord(quantity, singular, plural)
}

// WordSeries converts a list of words into a word series in English.
// It returns a string containing all the given words separated by commas,
// the coordinating conjunction, and a serial comma, as appropriate.
public func wordSeries(words: Array<String>, conjunction: String): String {
    let l = words.size
    match (l) {
        case 0 => return ""
        case 1 => return words[0]
        case _ => var tmp = ""
                  let lastWord = words[l-1]
                  for (i in 0..l-1) {
                        tmp += words[i]
                        if (i != l-2) {
                            tmp += ", "
                        }
                  }
                  return tmp + " " + conjunction + " " + lastWord
    }
}

// OxfordWordSeries converts a list of words into a word series in English,
// using an Oxford comma (https://en.wikipedia.org/wiki/Serial_comma). It
// returns a string containing all the given words separated by commas, the
// coordinating conjunction, and a serial comma, as appropriate.
public func oxfordWordSeriesTest(words: Array<String>, conjunction: String): String {
    let l = words.size
    match (l) {
        case 0 => return ""
        case 1 => return words[0]
        case 2 => return words[0] + " " + conjunction + " " + words[1]
        case _ => var tmp = ""
                  let lastWord = words[l-1]
                  for (i in 0..l-1) {
                        tmp += words[i]
                        if (i != l-2) {
                            tmp += ", "
                        }
                  }
                  return tmp + ", " + conjunction + " " + lastWord
    }
}