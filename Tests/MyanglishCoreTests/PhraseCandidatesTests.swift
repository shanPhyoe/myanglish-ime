import Testing
@testable import MyanglishCore

@Test(arguments: [
    ("myanmar", "မြန်မာ"),
    ("htamin", "ထမင်း"),
    ("mingalarbar", "မင်္ဂလာပါ"),
    ("barlal", "ဘာလဲ"),
    ("hotekae", "ဟုတ်ကဲ့"),
    ("chittal", "ချစ်တယ်"),
    ("kyayzutinbartal", "ကျေးဇူးတင်ပါတယ်"),
    ("thammata", "သမ္မတ"),
    ("kamba", "ကမ္ဘာ့"),
    ("hlwam", "လွှမ်း"),
    ("shway", "ရွှေ"),
    ("myi", "မည်"),
    ("car", "ကား"),
    ("dandaryi", "ဒဏ္ဍာရီ"),
    ("shwe", "ရွှေ"),
    ("thau", "သူ့"),
    ("wel", "ဝယ်"),
    ("kyway", "ကျွေး"),
    ("kyaway", "ကျွေး"),
    ("htwt", "ထွက်"),
    ("phayar", "ဘုရား"),
    ("hnite", "၌"),
    ("nite", "၌"),
    ("ywe", "၍"),
    ("ywae", "၍"),
    ("loat", "လုပ်"),
    ("kyut", "ကျွတ်"),
    ("thadingyut", "သီတင်းကျွတ်"),
    ("u", "ဦး"),
    ("oo", "ဦး"),
    ("ser", "စား"),
    ("ahluu", "အလှူ"),
    ("thone", "သုံး"),
    ("tone", "သုံး"),
    ("thamada", "သမ္မတ"),
    ("thu", "သူ"),
    ("aye", "အေး"),
    ("dokekha", "ဒုက္ခ"),
    ("twy", "တွေ"),
    ("gyi", "ကြီး"),
])
func dictionaryPicksRealWord(typed: String, expected: String) {
    #expect(phraseCandidates(for: typed).first == expected)
}

@Test func singleSyllableShowsBothTones() {
    let results = phraseCandidates(for: "kar")
    #expect(results.contains("ကာ"))
    #expect(results.contains("ကား"))
}

@Test func soundChangeOnlyInsideWords() {
    #expect(phraseCandidates(for: "bar").first == "ဘာ")
    #expect(phraseCandidates(for: "kabar").contains("ကပါ"))
}

@Test func kinziMatchesPlainSpelling() {
    #expect(normalize("မင်္ဂလာ") == "မင်ဂလာ")
    #expect(wordList.lookup("မင်ဂလာ")?.word == "မင်္ဂလာ")
}

@Test func firstCandidateMatchesConvertPhrase() {
    for input in ["chittal", "myanmar", "mingalarbar", "naykaunglar"] {
        #expect(phraseCandidates(for: input).first == convertPhrase(input))
    }
}

@Test func neverMoreThanNine() {
    #expect(phraseCandidates(for: "kyayzutinbartal").count <= maxCandidates)
}

@Test func noDuplicates() {
    let results = phraseCandidates(for: "myanmar")
    #expect(Set(results).count == results.count)
}

@Test func unknownHasNoPhraseCandidates() {
    #expect(phraseCandidates(for: "xyz").isEmpty)
}

@Test func emptyHasNoPhraseCandidates() {
    #expect(phraseCandidates(for: "").isEmpty)
    #expect(Composer().candidates.isEmpty)
}

@Test func pickChoosesByNumber() {
    var composer = Composer()
    for letter in "kar" {
        composer.type(letter)
    }
    let second = composer.candidates[1]
    #expect(composer.pick(1) == second)
    #expect(composer.isEmpty)
}

@Test func pickOutOfRangeKeepsTyped() {
    var composer = Composer()
    for letter in "xyz" {
        composer.type(letter)
    }
    #expect(composer.pick(0) == "xyz")
}

@Test func auListsBothUs() {
    let results = phraseCandidates(for: "au")
    #expect(results.contains("အု"))
    #expect(results.contains("ဥ"))
}

@Test func rareStandaloneVowelsAreCandidates() {
    #expect(phraseCandidates(for: "aw").contains("ဪ"))
    #expect(phraseCandidates(for: "ay").contains("ဧ"))
}

@Test func standaloneVowelIsNotFirstMidWord() {
    #expect(phraseCandidates(for: "ahlu").first?.contains("ဦး") == false)
}

@Test(arguments: ["nae", "nay", "nayh"])
func nayCandidatesIncludeDay(typed: String) {
    #expect(phraseCandidates(for: typed).contains("နေ့"))
}

@Test(arguments: ["lal", "lel"])
func ehSoundGivesNyaFinal(typed: String) {
    #expect(phraseCandidates(for: typed).contains("လည်"))
}

@Test func eiListsBothIs() {
    let results = phraseCandidates(for: "ei")
    #expect(results.contains("ဤ"))
    #expect(results.contains("အိ"))
    #expect(results.contains("၏"))
}

@Test func oneSyllableComesBeforeSplits() {
    #expect(Array(phraseCandidates(for: "aye").prefix(2)) == ["အေး", "အေ့"])
}

@Test func yMedialOAlsoMeansHighTone() {
    let results = phraseCandidates(for: "myo")
    #expect(results.contains("မျိုး"))
    #expect(results.contains("မြိုး"))
    #expect(!phraseCandidates(for: "ko").contains("ကိုး"))
}

@Test func oListsKoeTail() {
    #expect(phraseCandidates(for: "ko").contains("ကိုယ်"))
    #expect(phraseCandidates(for: "koh").contains("ကိုယ့်"))
}

@Test(arguments: ["lal", "lel", "ll"])
func ehSoundGivesAlso(typed: String) {
    #expect(phraseCandidates(for: typed).contains("လည်း"))
}

@Test(arguments: [("kyunt", "ကျွန့်"), ("kyun", "ကျွန်"), ("kyon", "ကျွန်"), ("kyoon", "ကျွန်း")])
func waswayNaEndings(typed: String, expected: String) {
    #expect(phraseCandidates(for: typed).contains(expected))
}

@Test(arguments: [("kwamt", "ကွမ့်"), ("kwam", "ကွမ်"), ("kwamm", "ကွမ်း"), ("kun", "ကွမ်း")])
func waswayMaEndings(typed: String, expected: String) {
    #expect(phraseCandidates(for: typed).contains(expected))
}

@Test(arguments: [("yunt", "ရွံ့"), ("yun", "ရွံ"), ("yon", "ရွံ")])
func waswayAnusvaraEndings(typed: String, expected: String) {
    #expect(phraseCandidates(for: typed).contains(expected))
}

@Test(arguments: ["tut", "toot", "thoot"])
func zincSpellings(typed: String) {
    #expect(phraseCandidates(for: typed).first == "သွပ်")
}

@Test(arguments: [("nyin", "ညဉ်"), ("nyint", "ညဉ့်")])
func nyaFinalEndings(typed: String, expected: String) {
    #expect(phraseCandidates(for: typed).contains(expected))
}

@Test func spokenFormDropsSilentStackedLetter() {
    #expect(spokenForm("သမ္မတ") == "သမတ")
    #expect(spokenForm("ဒုက္ခ") == "ဒုခ")
    #expect(spokenForm("ပါ") == nil)
}

@Test(arguments: [
    ("bo", "ဗိုလ်"),
    ("sinsar", "စဉ်းစား"),
    ("mae", "မယ့်"),
    ("dat", "ဓာတ်"),
    ("khit", "ခေတ်"),
    ("gone", "ဂုဏ်"),
    ("yin", "ယာဉ်"),
    ("pote", "ပုဒ်"),
    ("nyan", "ဉာဏ်"),
])
func rareEndings(typed: String, expected: String) {
    #expect(phraseCandidates(for: typed).contains(expected))
}
