# myanglish-ime

A macOS keyboard (input method) for Burmese. Type in Myanglish (Burmese written with English letters), press space, and get Burmese script.

```
mingalarbar  →  မင်္ဂလာပါ
```

> Status: early learning project. Not usable yet.

## Goals

- Type Burmese phonetically, the way people already type on chat apps
- Output Unicode Burmese only (no Zawgyi)
- Show a candidate list when one sound has several spellings
- Learn from the words the user picks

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

## Install

```sh
./scripts/install.sh
```

Then: System Settings → Keyboard → Input Sources → Edit → **+** → Burmese → **Myanglish**.

## Word list

Word frequencies come from [myWord](https://github.com/ye-kyaw-thu/myWord) by Ye Kyaw Thu (MIT, see `data/myWord-LICENSE.txt`). To rebuild `WordData.swift`:

```sh
curl -LO https://raw.githubusercontent.com/ye-kyaw-thu/myWord/main/dict_ver1/unigram-word.txt
swift scripts/make-words.swift unigram-word.txt
```

## License

MIT
