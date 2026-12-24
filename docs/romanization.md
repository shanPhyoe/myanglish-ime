# Myanglish romanization rules

How each Burmese syllable is typed. The engine reads these tables.

- A spelling with one match goes straight in.
- A spelling with several matches shows them as candidates.

## Tone markers (general patterns)

| Tone | Pattern | Example |
|---|---|---|
| Short (creaky) | base, or ending in `h` / `t` | `ka`, `kayh`, `kant` |
| Low | `r` for a, long vowel otherwise | `kar`, `kee` |
| High | `rr` for a, doubled letter otherwise | `karr`, `keee` |

The source of truth is `Sources/MyanglishCore/Tables.swift`. These tables mirror it.

## Open vowels (shown with က)

| Sound | Short | Low | High |
|---|---|---|---|
| a | က `ka`, ကာ့ `ka` | ကာ `kr`, `kar`, `ker` | ကား `kr`, `kar`, `karr`, `ker` |
| i | ကိ `ki` | ကီ `ki`, `ke`, `kee` | ကီး `kee`, `keee` |
| u | ကု `ku`, ကူ့ `kau` | ကူ `kuu`, `koo`, `ku` | ကူး `kue`, `kuu`, `koo`, `ku` |
| ay | ကေ့ `kae`, `kaye`, `kayh`, `kay` | ကေ `kay`, `kai`, `ke` | ကေး `kay`, `kayy`, `kaye` |
| eh | ကဲ့ `kae`, `kalt` | ကယ် `kal`, `kl`, `kel` | ကဲ `kal`, `kl`, `kel` |
| aw | ကော့ `kot`, `kort`, `kawh`, `kawt` | ကော် `kaw`, `kor` | ကော `kaw`, `kaww`, `kall` |
| o | ကို့ `koh` | ကို `ko` | ကိုး `koe` |
| o (ိုယ်) | ကိုယ့် `koh` | ကိုယ် `ko` | — |

After a `w` cluster, `y` alone also means ေ: `twy` → တွေ, `lwy` → လွေ.

After a ျ/ြ cluster, `o` also means ိုး: `myo` → မြို, မျိုး, မြိုး. Elsewhere `o` is ို only (`ko` → ကို).

## Vowels with endings (shown with က)

| Sound | Short | Low | High |
|---|---|---|---|
| an | ကန့် `kant`, `kanh` | ကန် `kan` | ကန်း `kan`, `ken`, `kann` |
| in | ကင့် `kint`, `kink`, `kinh` | ကင် `kin` | ကင်း `kin`, `king`, `kinn` |
| in (ဉ်, rare, last) | ကဉ့် `kint` | ကဉ် `kin` | — |
| ein | ကိန့် `kaint`, `keint`, `keinh` | ကိန် `kain`, `kein`, `keain` | ကိန်း `keinn`, `kein`, `kain`, `keain`, `ken` |
| on | ကုန့် `kont`, `koont` | ကုန် `kone`, `kome` | ကုန်း `kone`, `kome` |
| aung | ကောင့် `kount`, `kaunt`, `kaungh` | ကောင် `kaung`, `kong` | ကောင်း `kaungg`, `kaung`, `kong` |
| ine | ကိုင့် `kaingh` | ကိုင် `kaing`, `kine`, `kai`, `ki` | ကိုင်း `kine`, `kaing`, `kai`, `kaingg` |

## Rare endings (listed last)

These come after the common endings, so they only come first when the dictionary knows the word.

| Ending | Example | Spellings |
|---|---|---|
| ဉ်း | စဉ်းစား | `in` |
| ယ့် | မယ့် | `ae`, `alt` |
| ိုလ် | ဗိုလ် | `o`, `ol` |
| ာတ် | ဓာတ် | `at` |
| ေတ် | ခေတ် | `it` |
| ုဏ် | ဂုဏ် | `one` |
| ာဉ် | ယာဉ် | `in` |
| ာန်, ာန်း | တိရစ္ဆာန် | `an` |
| ာယ် | အန္တရာယ် | `al`, `l` |
| ုဒ် | ပုဒ်မ | `ote`, `oke` |
| ာဏ် | ဉာဏ် | `an` |

English loan words (number, card, league) are in the loan-word list instead, see below.

## Same sound, different spelling

These Burmese spellings sound like a row above and show up as extra candidates.

| Sound | Short | Low | High |
|---|---|---|---|
| i (ည်) | ကည့် `ki` | ကည် `ki`, `ke`, `kee`, `kal`, `kel` (eh sound, as in လည်) | ကည်း `kee`, `keee`, `kal`, `kel`, `kl` (eh sound, as in လည်း) |
| an (မ်) | ကမ့် `kamt`, `kant`, `kanh` | ကမ် `kam`, `kan` | ကမ်း `kamm`, `kam`, `kann`, `kan` |
| an (ံ) | ကံ့ `kant`, `kanh` | ကံ `kan` | — |
| ein (ိမ်) | ကိမ့် `kaint`, `keinh`, `keint` | ကိမ် `kein`, `kain`, `keain` | ကိမ်း `kame` |
| on (ုမ်) | ကုမ့် `kont`, `koont`, `konh` | ကုမ် `kome`, `kone` | ကုမ်း `kome`, `kone` |
| on (ုံ) | ကုံ့ `kont`, `koont`, `konh` | ကုံ `kone`, `kome` | ကုံး `kone`, `kome` |
| on (ွန်) | ကွန့် `kunt` | ကွန် `kon`, `kun` | ကွန်း `koon` |
| on (ွမ်) | ကွမ့် `kwamt` | ကွမ် `kwam` | ကွမ်း `kwam`, `kwamm`, `kun` |
| on (ွံ) | ကွံ့ `kunt` | ကွံ `kun`, `kon` | — |

## Stop endings (one tone only, shown with က)

| Sound | Burmese | Spellings |
|---|---|---|
| at | ကတ် | `kat`, `ket`, `kap` |
| at (ပ်) | ကပ် | `kap`, `kat`, `ket` |
| it | ကစ် | `kit`, `kis`, `kid` |
| et | ကက် | `ket`, `kat`, `kt` |
| ate | ကိတ်, ကိပ် | `kate`, `keik`, `kake`, `kade`, `kape` |
| oke | ကုတ်, ကုပ် (ကုက် rare, last) | `kote`, `koke`, `kode`, `kope`, `koat` |
| ut | ကွတ် | `kut` (ကျွတ် `kyut`) |
| ut (ွပ်) | ကွပ် | `kut`, `koot` (သွပ် `thoot`) |
| out | ကောက် | `kout`, `kauk` |
| ike | ကိုက် | `kite`, `kike` |

## Tall ါ

After ခ ဂ င ဒ ပ ဝ, ာ is written as ါ: `ngar` = ငါ, `par` = ပါ, `paw` = ပေါ်.

## Ambiguous spellings (examples)

The engine builds these automatically: any spelling used by more than one row shows all of them as candidates.

| Typed | Candidates |
|---|---|
| `kar`, `kr` | ကာ, ကား |
| `ki` | ကိ, ကီ, ကည့်, ကည်, ကိုင် |
| `kae` | ကေ့, ကဲ့ |
| `kan` | ကန်, ကန်း, ကမ်, ကမ်း, ကံ |
| `kone` | ကုန်, ကုန်း, ကုမ်, ကုမ်း |
| `kat`, `ket` | ကတ်, ကပ်, ကက် |

## Consonants

Every vowel rule above works with every consonant: `k` + `arr` = ကား, `l` + `arr` = လား.

**Chat shorthand:** consonant + `r` = the `ar` sound: `lr` = လာ / လား, `ngr` = ငါ.

| Group | Burmese → typed |
|---|---|
| k row | က `k` · ခ `kh` · ဂ `g` · ဃ `g` · င `ng` |
| s row | စ `s` · ဆ `hs`, `s` · ဇ `z` · ဈ `z` · ည `ny` |
| t row | တ `t` · ထ `ht` · ဒ `d` · ဓ `d` · န `n` |
| p row | ပ `p` · ဖ `ph` · ဗ `b` · ဘ `b` · မ `m` |
| others | ယ `y` · ရ `y`, `r` · လ `l` · ဝ `w` · သ `th` · ဟ `h` |
| vowel carrier | အ has no letter: `ar` = အာ, `ein` = အိမ် |

**Rare letters** (mostly Pali loan words) share a spelling with their common twin: ဋ `t` · ဌ `ht` · ဍ ဎ `d` · ဏ `n` · ဠ `l` · ဉ `ny`. ဏ် is also an `an` ending, after န်, မ်, ံ. They come after the common letter, so they are only first when the dictionary knows the word (`dandaryi` → ဒဏ္ဍာရီ).

**Shared spellings** (show candidates): `s` = စ/ဆ, `g` = ဂ/ဃ, `z` = ဇ/ဈ, `d` = ဒ/ဓ, `b` = ဗ/ဘ, `y` = ယ/ရ.

## Medials

ျ and ြ sound the same, so they share a spelling and show both as candidates.

| Medial | Example | Spellings |
|---|---|---|
| ျ / ြ | ကျ, ကြ | `ky` |
| ျ / ြ | ပျ, ပြ · မျ, မြ | `py` · `my` |
| ွ | ကွ, သွ | `kw` · `thw` |
| ှ | မှ · နှ · လှ | `hm`, `mh` · `hn`, `nh` · `hl`, `lh` |
| ျ / ြ + ွ | ကျွ, ကြွ · ချွ | `kyw`, `kyaw` · `chw`, `chaw` |
| ွ + ှ | လွှ · မွှ · ရွှ | `hlw`, `lhw` · `hmw`, `mhw` · `shw` |

### Combinations that change sound

| Burmese | Spellings |
|---|---|
| ချ, ခြ | `ch` |
| ဂျ, ဂြ | `gy`, `j` |
| ရှ, လျှ, သျှ | `sh` |
| ငြ | `ny` (rare, candidate of ည) |

## Word shortcuts

Whole words typed as English or loan words. These are not syllable rules.

| Typed | Burmese | Meaning |
|---|---|---|
| `car` | ကား | car |
| `count` | ကောင့် | (sounds like English "count") |
| `kg` | ကောင်, ကောင်း | chat shorthand |
| `myi` | မည် | spoken form of မည် |
| `au` | အု, ဥ | the u sound on its own |
| `phayar` | ဘုရား | spoken form (ဘု said "pha") |
| `hnite`, `nite` | ၌ | at / in (formal) |
| `ywe`, `ywae` | ၍ | and / so (formal) |
| `thadingyut` | သီတင်းကျွတ် | month name |
| `u`, `oo` | ဦး | U (Mr.), head |
| `ei` | ဤ, အိ, ၏ | this (formal); the i sound on its own; 's (formal) |
| `aw` | ဪ | oh! |
| `ay` | ဧ | as in ဧပြီ |
| `tone` | သုံး | three (also `thone`) |
| `gyi` | ကြီး | big (spoken form) |
| `tut`, `toot` | သွပ် | zinc (spoken form) |

## Loan words

Type the English spelling of a loan word and its Burmese spelling comes first. The list is in `Sources/MyanglishCore/LoanWords.swift`; every entry must be in the dictionary.

| Typed | Burmese |
|---|---|
| `number` | နံပါတ် |
| `league` | လိဂ် |
| `buddha` | ဗုဒ္ဓ |
| `computer` | ကွန်ပျူတာ |
| `phone` + `number` | ဖုန်းနံပါတ် |
