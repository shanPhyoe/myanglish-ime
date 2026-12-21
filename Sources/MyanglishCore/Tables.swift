// The tables from docs/romanization.md, as Swift data.
// If you change a spelling here, change it in the spec too.

let consonants: [Consonant] = [
    // k row
    Consonant(burmese: "က", spellings: ["k"]),
    Consonant(burmese: "ခ", spellings: ["kh"]),
    Consonant(burmese: "ဂ", spellings: ["g"]),
    Consonant(burmese: "ဃ", spellings: ["g"]),
    Consonant(burmese: "င", spellings: ["ng"]),
    // s row
    Consonant(burmese: "စ", spellings: ["s"]),
    Consonant(burmese: "ဆ", spellings: ["hs", "s"]),
    Consonant(burmese: "ဇ", spellings: ["z"]),
    Consonant(burmese: "ဈ", spellings: ["z"]),
    Consonant(burmese: "ည", spellings: ["ny"]),
    // t row
    Consonant(burmese: "တ", spellings: ["t"]),
    Consonant(burmese: "ထ", spellings: ["ht"]),
    Consonant(burmese: "ဒ", spellings: ["d"]),
    Consonant(burmese: "ဓ", spellings: ["d"]),
    Consonant(burmese: "န", spellings: ["n"]),
    // p row
    Consonant(burmese: "ပ", spellings: ["p"]),
    Consonant(burmese: "ဖ", spellings: ["ph"]),
    Consonant(burmese: "ဗ", spellings: ["b"]),
    Consonant(burmese: "ဘ", spellings: ["b"]),
    Consonant(burmese: "မ", spellings: ["m"]),
    // others
    Consonant(burmese: "ယ", spellings: ["y"]),
    Consonant(burmese: "ရ", spellings: ["y", "r"]),
    Consonant(burmese: "လ", spellings: ["l"]),
    Consonant(burmese: "ဝ", spellings: ["w"]),
    Consonant(burmese: "သ", spellings: ["th"]),
    Consonant(burmese: "ဟ", spellings: ["h"]),
    // Vowel carrier: no letter typed.  "" + "ar" = "ar" → အာ
    Consonant(burmese: "အ", spellings: [""]),
]

let vowels: [Vowel] = [
    // a
    Vowel(tone: .short, burmese: "", spellings: ["a"]),
    Vowel(tone: .low, burmese: "ာ", spellings: ["r", "ar"]),
    Vowel(tone: .high, burmese: "ား", spellings: ["r", "ar", "arr"]),
    // i
    Vowel(tone: .short, burmese: "ိ", spellings: ["i"]),
    Vowel(tone: .low, burmese: "ီ", spellings: ["i", "e", "ee"]),
    Vowel(tone: .high, burmese: "ီး", spellings: ["ee", "eee"]),
    // i, also spelled ည် (ကြည့်, ပြည်)
    Vowel(tone: .short, burmese: "ည့်", spellings: ["i"]),
    Vowel(tone: .low, burmese: "ည်", spellings: ["i", "e", "ee"]),
    Vowel(tone: .high, burmese: "ည်း", spellings: ["ee", "eee"]),
    // u
    Vowel(tone: .short, burmese: "ု", spellings: ["u"]),
    Vowel(tone: .low, burmese: "ူ", spellings: ["uu", "oo"]),
    Vowel(tone: .high, burmese: "ူး", spellings: ["ue", "uu", "oo"]),
    // ay
    Vowel(tone: .short, burmese: "ေ့", spellings: ["ae", "aye", "ayh"]),
    Vowel(tone: .low, burmese: "ေ", spellings: ["ay", "ai"]),
    Vowel(tone: .high, burmese: "ေး", spellings: ["ay", "ayy"]),
    // eh
    Vowel(tone: .short, burmese: "ဲ့", spellings: ["ae", "alt"]),
    Vowel(tone: .low, burmese: "ယ်", spellings: ["al", "l"]),
    Vowel(tone: .high, burmese: "ဲ", spellings: ["al", "l"]),
    // aw
    Vowel(tone: .short, burmese: "ော့", spellings: ["ot", "ort", "awh", "awt",]),
    Vowel(tone: .low, burmese: "ော်", spellings: ["aw", "or"]),
    Vowel(tone: .high, burmese: "ော", spellings: ["aw", "aww", "all"]),
    // o
    Vowel(tone: .short, burmese: "ို့", spellings: ["oh"]),
    Vowel(tone: .low, burmese: "ို", spellings: ["o"]),
    Vowel(tone: .high, burmese: "ိုး", spellings: ["oe"]),

    // an (also spelled မ် and ံ)
    Vowel(tone: .short, burmese: "န့်", spellings: ["ant", "anh"]),
    Vowel(tone: .low, burmese: "န်", spellings: ["an"]),
    Vowel(tone: .high, burmese: "န်း", spellings: ["an", "en", "ann"]),
    Vowel(tone: .short, burmese: "မ့်", spellings: ["amt", "ant", "anh"]),
    Vowel(tone: .low, burmese: "မ်", spellings: ["am", "an"]),
    Vowel(tone: .high, burmese: "မ်း", spellings: ["amm", "am", "ann", "an"]),
    Vowel(tone: .short, burmese: "ံ့", spellings: ["ant", "anh"]),
    Vowel(tone: .low, burmese: "ံ", spellings: ["an"]),
    // in
    Vowel(tone: .short, burmese: "င့်", spellings: ["int", "ink", "inh"]),
    Vowel(tone: .low, burmese: "င်", spellings: ["in"]),
    Vowel(tone: .high, burmese: "င်း", spellings: ["in", "ing", "inn"]),
    // ein (also spelled ိမ်)
    Vowel(tone: .short, burmese: "ိန့်", spellings: ["aint", "eint", "einh"]),
    Vowel(tone: .low, burmese: "ိန်", spellings: ["ain", "ein", "eain"]),
    Vowel(tone: .high, burmese: "ိန်း", spellings: ["einn", "ein", "ain", "eain", "en"]),
    Vowel(tone: .short, burmese: "ိမ့်", spellings: ["aint", "einh", "eint"]),
    Vowel(tone: .low, burmese: "ိမ်", spellings: ["ein", "ain", "eain"]),
    Vowel(tone: .high, burmese: "ိမ်း", spellings: ["ame"]),
    // on (also spelled ုမ်)
    Vowel(tone: .short, burmese: "ုန့်", spellings: ["ont", "oont"]),
    Vowel(tone: .low, burmese: "ုန်", spellings: ["one", "ome"]),
    Vowel(tone: .high, burmese: "ုန်း", spellings: ["one", "ome"]),
    Vowel(tone: .short, burmese: "ုမ့်", spellings: ["ont", "oont", "onh"]),
    Vowel(tone: .low, burmese: "ုမ်", spellings: ["ome", "one"]),
    Vowel(tone: .high, burmese: "ုမ်း", spellings: ["ome", "one"]),
    // aung
    Vowel(tone: .short, burmese: "ောင့်", spellings: ["ount", "aunt", "aungh"]),
    Vowel(tone: .low, burmese: "ောင်", spellings: ["aung", "ong"]),
    Vowel(tone: .high, burmese: "ောင်း", spellings: ["aungg", "aung", "ong"]),
    // ine
    Vowel(tone: .short, burmese: "ိုင့်", spellings: ["aingh"]),
    Vowel(tone: .low, burmese: "ိုင်", spellings: ["aing", "ine", "ai", "i"]),
    Vowel(tone: .high, burmese: "ိုင်း", spellings: ["ine", "aing", "ai", "aingg"]),

    // Stop endings: one tone only
    Vowel(tone: .short, burmese: "တ်", spellings: ["at", "et", "ap"]),
    Vowel(tone: .short, burmese: "ပ်", spellings: ["ap", "at", "et"]),
    Vowel(tone: .short, burmese: "စ်", spellings: ["it", "is", "id"]),
    Vowel(tone: .short, burmese: "က်", spellings: ["et", "at"]),
    Vowel(tone: .short, burmese: "ိတ်", spellings: ["ate", "eik", "ake", "ade", "ape"]),
    Vowel(tone: .short, burmese: "ိပ်", spellings: ["ape", "ate", "eik", "ake", "ade"]),
    Vowel(tone: .short, burmese: "ုတ်", spellings: ["ote", "oke", "ode", "ope"]),
    Vowel(tone: .short, burmese: "ုပ်", spellings: ["ope", "ote", "oke", "ode"]),
    Vowel(tone: .short, burmese: "ောက်", spellings: ["out", "auk"]),
    Vowel(tone: .short, burmese: "ိုက်", spellings: ["ite", "ike"]),
]
