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

## Keys

| Key | What it does |
|---|---|
| letters | build the word (shown underlined) |
| space or Enter | type the highlighted candidate |
| 1–9 | type that candidate (when the list is showing) |
| ↑ / ↓ | move the highlight |
| Shift+Enter | type the letters or digits as typed (English) |
| Delete | remove the last letter |
| Esc | cancel |

Digits with no list showing become Burmese numbers on space or Enter.

Spelling rules are in [docs/romanization.md](docs/romanization.md).

## Roadmap

| # | Branch | Result |
|---|---|---|
| 0 | `main` (first commit) | Repo, README, license |
| 1 | `01-swift-basics` | Command-line tool + tests: `karr` → `ကား` |
| 2 | `02-syllable-rules` | Spec as Swift data; generator builds 1,700+ spellings with candidates |
| 3 | `03-segmenter` | Split `kyayzutinbartal` into syllables; convert whole phrases |
| 4 | `04-input-method-shell` | Empty keyboard that shows up in macOS |
| 5 | `05-wire-engine` | Typing + space gives Burmese |
| 6 | `06-candidates` | Candidate window, keys 1–9 to pick |
| 7 | `07-dictionary` | Ranked word dictionary |
| 8 | `08-user-learning` | Remembers what the user picks |

All lessons are done.

## Install

```sh
./scripts/install.sh
```

Then: System Settings → Keyboard → Input Sources → Edit → **+** → Burmese → **Myanglish**.

Run the script again after pulling changes. Your learned picks are kept in `~/Library/Application Support/Myanglish/learned.json`.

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
