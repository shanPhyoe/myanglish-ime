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

let confirmedOutsideDictionary: Set<String> = ["ဘီစကွတ်", "ဟက်ကာ", "ဘားကုဒ်", "မောက်စ်", "အက်ပ်", "ဆင်းဒဝစ်ချ်", "ဆော့စ်", "စလစ်ပါ", "ဘရပ်ရှ်", "အိတ်စ်ရေး", "ဘလူးဘယ်ရီ", "စပက်ဂတီ", "ဒရယ်လ်", "စတိတ်ခ်", "လော်ရီ", "ချာဂျာ", "စကင်နာ", "ဘလန်ဒါ", "ကေဘယ်", "ဆော့ကတ်", "ဖိုလ်ဒါ", "စတေပလာ", "နုတ်ဘုတ်", "ဘရာ", "စကာ့ဖ်", "ဂလပ်ဗ်", "ပလာစတာ", "ဂေါ့ဇ်", "ဘင်ဒေ့", "ကက်ဆူးလ်", "ဆလတ်", "ဆူရှီ", "ဟော့ဒေါ့", "ပင်ပေါင်", "ဘောက်ဆင်", "ဘက်ဒ်မင်တန်", "ဗိုင်းအိုလင်", "ထရမ်းပက်", "ဆက်ဆိုဖုန်း", "ဖလွတ်", "ဟတ်ဖုန်း", "အမ်ပလီဖိုင်ယာ", "တင်ပို", "မယ်လိုဒီ", "ကော့ဒ်", "ရှန်ပူ", "ရီမုဒ်", "လက်ပ်တော့ပ်", "ပရိုဂျက်တာ"]

@Test func everyLoanWordIsInTheDictionary() {
    for words in loanWords.values {
        for word in words where !confirmedOutsideDictionary.contains(word) {
            #expect(wordList.exactWords.contains(word), "\(word)")
        }
    }
}
