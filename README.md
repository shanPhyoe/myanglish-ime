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

## Privacy

macOS warns that the developer "can access anything you type" for every input method not made by Apple. Here is what Myanglish actually does:

- **Nothing leaves your Mac.** There is no network code, and the App Sandbox blocks network access, so macOS itself stops it from going online.
- **No keystroke logging.** Myanglish only remembers which Burmese word you picked for a Myanglish spelling (`learned.json`) and the custom words you add (`custom.json`). Both are plain JSON in `~/Library/Application Support/Myanglish/`, so you can read or delete them anytime.
- **Password fields are ignored.** When macOS turns on secure input (password fields), Myanglish passes every key through untouched.
- **Sandboxed.** It can only read and write its own folder above. Check with:

```sh
codesign -d --entitlements - ~/Library/Input\ Methods/Myanglish.app
```

## Install

Requires macOS 14 Sonoma or later. Runs on Apple Silicon and Intel Macs.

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
