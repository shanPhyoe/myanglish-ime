import Testing
@testable import MyanglishCore

@Test(arguments: [
    ("number", "နံပါတ်"),
    ("league", "လိဂ်"),
    ("buddha", "ဗုဒ္ဓ"),
    ("computer", "ကွန်ပျူတာ"),
    ("phone", "ဖုန်း"),
    ("Hello", "ဟဲလို"),
    ("biscuit", "ဘီစကွတ်"),
    ("democracy", "ဒီမိုကရေစီ"),
    ("manager", "မန်နေဂျာ"),
    ("director", "ဒါရိုက်တာ"),
    ("microphone", "မိုက်ကရိုဖုန်း"),
    ("software", "ဆော့ဖ်ဝဲ"),
    ("app", "အက်ပ်"),
    ("pizza", "ပီဇာ"),
    ("sandwich", "ဆင်းဒဝစ်ချ်"),
    ("sweater", "ဆွယ်တာ"),
    ("slippers", "စလစ်ပါ"),
    ("committee", "ကော်မတီ"),
    ("xray", "အိတ်စ်ရေး"),
])
func loanWordComesFirst(typed: String, expected: String) {
    #expect(phraseCandidates(for: typed).first == expected)
}

@Test func loanWordWorksInsidePhrase() {
    #expect(phraseCandidates(for: "phonenumber").first == "ဖုန်းနံပါတ်")
}

let confirmedOutsideDictionary: Set<String> = ["ဘီစကွတ်", "ဟက်ကာ", "ဘားကုဒ်", "မောက်စ်", "အက်ပ်", "ဆင်းဒဝစ်ချ်", "ဆော့စ်", "စလစ်ပါ", "ဘရပ်ရှ်", "အိတ်စ်ရေး", "ဘလူးဘယ်ရီ", "စပက်ဂတီ", "ဒရယ်လ်", "စတိတ်ခ်"]

@Test func everyLoanWordIsInTheDictionary() {
    for words in loanWords.values {
        for word in words where !confirmedOutsideDictionary.contains(word) {
            #expect(wordList.exactWords.contains(word), "\(word)")
        }
    }
}
