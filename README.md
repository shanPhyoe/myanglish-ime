# myanglish-ime

A macOS keyboard (input method) for Burmese. Type in Myanglish (Burmese written with English letters), press space, and get Burmese script.

```
mingalarbar  →  မင်္ဂလာပါ
```

> Status: usable for everyday typing. Built as a learning project, one lesson per PR.

## Features

- Type Burmese phonetically, the way people already type on chat apps
- Unicode Burmese only (no Zawgyi)
- Numbered candidate list under the cursor, ranked by a 31,000-word dictionary
- Kinzi and stacked letters from plain spelling: `thammata` → သမ္မတ
- Remembers the words you pick and shows them first next time
- Burmese numbers: `2026` → ၂၀၂၆
- Loan words spelled the English way: `computer` → ကွန်ပျူတာ
- Custom words: set your own Burmese for any Myanglish word

## Keys

| Key | What it does |
|---|---|
| letters | build the word (shown underlined) |
| space or Enter | type the highlighted candidate |
| 1–9 | type that candidate (when the list is showing) |
| 0 | set a custom word for what you typed |
| ↑ / ↓ | move the highlight |
| Shift+Enter | type the letters or digits as typed (English) |
| Delete | remove the last letter |
| Esc | close the list and type the letters as typed (English) |

Digits with no list showing become Burmese numbers on space or Enter.

## Custom words

Press **0** while typing (or click the last row of the list), or open **ေA → Custom Words…** in the menu bar. Type the Burmese with Myanglish or the on-screen Myanmar keyboard, then press Enter. Custom words show first in the list.

Spelling rules are in [docs/romanization.md](docs/romanization.md).

## Install

```sh
./scripts/install.sh
```

Then: System Settings → Keyboard → Input Sources → Edit → **+** → Burmese → **Myanglish**.

Run the script again after pulling changes. Your learned picks and custom words are kept in `~/Library/Application Support/Myanglish/` (`learned.json`, `custom.json`).

## Develop

```sh
swift test                       # run the tests
swift run myanglish mingalarbar  # try a word in the terminal
```

## Word list

Word frequencies come from [myWord](https://github.com/ye-kyaw-thu/myWord) by Ye Kyaw Thu (MIT, see `data/myWord-LICENSE.txt`). To rebuild `WordData.swift`:

```sh
curl -LO https://raw.githubusercontent.com/ye-kyaw-thu/myWord/main/dict_ver1/unigram-word.txt
swift scripts/make-words.swift unigram-word.txt
```

## License

MIT
