# Myanglish romanization rules

How each Burmese syllable is typed. The engine reads these tables.

- A spelling with one match goes straight in.
- A spelling with several matches shows them as candidates.

## Tone markers

| Tone | Rule | Example |
|---|---|---|
| Short (creaky) | base, or `h` for ay / eh / aw / o | `ka`, `kayh`, `koh` |
| Low | `r` for a, long vowel otherwise | `kar`, `kee` |
| High | `rr` for a, tripled or doubled letter otherwise | `karr`, `keee` |

## Open vowels (shown with က)

| Sound | Short | Low | High |
|---|---|---|---|
| a | က `ka` | ကာ `kar`, `kr` | ကား `karr`, `kar`, `kr` |
| i | ကိ `ki` | ကီ `kee`, `ke` | ကီး `keee`, `kee` |
| u | ကု `ku` | ကူ `koo`, `kuu` | ကူး `kooo`, `koo`, `kuu`, `ku` |
| ay | ကေ့ `kayh` | ကေ `kay` | ကေး `kayy` |
| eh | ကဲ့ `kalh`, `kae` | ကယ် `kal` | ကဲ `kall` |
| aw | ကော့ `kawh` | ကော် `kaw` | ကော `kaww` |
| o | ကို့ `koh` | ကို `ko` | ကိုး `koe` |

## Vowels with endings (shown with က)

| Sound | Short | Low | High |
|---|---|---|---|
| an | ကန့် `kanh`, `kant` | ကန် `kan` | ကန်း `kann`, `ken`, `kan` |
| in | ကင့် `kinh`, `kint`, `kink` | ကင် `kin` | ကင်း `kinn`, `kin`, `king` |
| ein | ကိန့် `kaint`, `keinh`, `keint` | ကိန် `kein`, `kain`, `keain` | ကိန်း `keinn`, `kein`, `kain`, `keain` |
| on | ကုန့် `kont`, `konh`, `koont` | ကုန် `kon` | ကုန်း `konn`, `kon` |
| aung | ကောင့် `kount`, `kaunt`, `kaungh` | ကောင် `kaung`, `kong` | ကောင်း `kaungg`, `kaung`, `kong` |
| ine | ကိုင့် `kaingh` | ကိုင် `kaing`, `kine`, `kai`, `ki` | ကိုင်း `kaingg`, `kaing`, `kine`, `kai` |

## Same sound, different spelling

These Burmese spellings sound the same as a row above, so they use the same Myanglish spellings and show up as extra candidates.

| Sound | Main row | Also matches |
|---|---|---|
| an | ကန့် ကန် ကန်း | ကမ့် ကမ် ကမ်း · ကံ့ ကံ ကံး |
| ein | ကိန့် ကိန် ကိန်း | ကိမ့် ကိမ် ကိမ်း |
| on | ကုန့် ကုန် ကုန်း | ကုမ့် ကုမ် ကုမ်း |
| i | ကိ ကီ ကီး | ကည့် ကည် ကည်း |

## Stop endings (one tone only, shown with က)

ပ် sounds the same as တ်, so each တ် row also matches the ပ် spelling (ကပ်, ကိပ်, ကုပ်).

| Sound | Burmese | Spellings |
|---|---|---|
| at | ကတ် (ကပ်) | `kat`, `ket`, `kap` |
| it | ကစ် | `kit`, `kid` |
| et | ကက် | `ket`, `kat` |
| ate | ကိတ် (ကိပ်) | `kate`, `keik`, `kake`, `kade` |
| oke | ကုတ် (ကုပ်) | `kote`, `koke`, `kode` |
| out | ကောက် | `kauk`, `kout` |
| ike | ကိုက် | `kite`, `kike` |

## Ambiguous spellings (show candidates)

**Rule:** a plain (low-tone) spelling always shows both the low and the high tone as candidates.

| Typed | Candidates |
|---|---|
| `kar`, `kr` | ကာ, ကား |
| `kee` | ကီ, ကီး |
| `koo`, `kuu` | ကူ, ကူး |
| `ku` | ကု, ကူး |
| `kan` | ကန်, ကန်း |
| `kin` | ကင်, ကင်း |
| `kein`, `kain`, `keain` | ကိန်, ကိန်း |
| `kon` | ကုန်, ကုန်း |
| `kaung`, `kong` | ကောင်, ကောင်း |
| `kaing`, `kine`, `kai` | ကိုင်, ကိုင်း |
| `ki` | ကိ, ကိုင် |
| `ken` | ကန်း, ကိန်, ကိန်း, ကင် |
| `kat`, `ket` | ကတ်, ကပ်, ကက် |
| `kate` | ကိတ်, ကိပ် |
| `kote` | ကုတ်, ကုပ် |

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

**Rare letters** (ဋ ဌ ဍ ဎ ဏ ဠ, mostly Pali loan words) only appear as candidates, never as the first pick.

**Shared spellings** (show candidates): `s` = စ/ဆ, `g` = ဂ/ဃ, `z` = ဇ/ဈ, `d` = ဒ/ဓ, `b` = ဗ/ဘ, `y` = ယ/ရ.

## Medials

ျ and ြ sound the same, so they share a spelling and show both as candidates.

| Medial | Example | Spellings |
|---|---|---|
| ျ / ြ | ကျ, ကြ | `ky` |
| ျ / ြ | ပျ, ပြ · မျ, မြ | `py` · `my` |
| ွ | ကွ, သွ | `kw` · `thw` |
| ှ | မှ · နှ · လှ | `hm`, `mh` · `hn`, `nh` · `hl`, `lh` |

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
