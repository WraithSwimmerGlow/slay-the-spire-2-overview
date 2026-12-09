# Slay the Spire 2 Overview

Slay the Spire 2 overview, 2026. This page covers Deck Planner, Relic List, Potion Notes 2hs.

`slay-the-spire-2` `slay-the-spire` `rpg` `gaming` `open-world` `windows` `linux` `macos` `guide` `notes` `presets` `games` `pc-gaming` `software` `settings` `pc` `game` `video-games` `wiki` `reference`

<p align="center"><a href="https://github.com/harrisopy145@gmail.com/slay-the-spire-2-overview/releases/latest"><img alt="Get the notes — click Releases" height="120" src="https://img.shields.io/badge/DOWNLOAD-7851ff?style=for-the-badge&logo=book&logoColor=white&labelColor=2a1848"></a><br>Click [Releases](https://github.com/harrisopy145@gmail.com/slay-the-spire-2-overview/releases/latest) to download the latest pack.
</p>

![Slay the Spire 2 preview](preview.png)

*Preview · Slay the Spire 2 · 2026*


> Slay the Spire 2 on Windows, macOS and Linux, 2026. Community notes gathered on one page.

The Download button under the title is the only link. Mark 4esz.

The rest of the page is **Deck Planner**, **Relic List**, **Potion Notes 2hs**, a short disclaimer and the samples.


## Disclaimer

| | |
|---|---|
| Unofficial | A reader put this Slay the Spire 2 page together. Names and marks stay with their owners. |
| Text only | You get notes and example values. No installer comes with the page. Mark 5m7k. |
| No accounts | No login is collected here. Nothing on the page takes a payment. Mark 8j4d. |
| Rules | Slay the Spire 2 has its own rules, and this page does not replace them. Also follow the rules of the site that hosts the page. |
| Examples | Numbers in the tables are samples. They only show how the note is laid out. Mark 45bx. |


## Functions

The sample files use the same names as the functions: Deck Planner, Relic List, Potion Notes 2hs.

| Function | Note |
|---|---|
| **Deck Planner** | Deck Planner on the Slay the Spire 2 page. |
| **Relic List** | Relic List stays in the Slay the Spire 2 sample. |
| **Potion Notes 2hs** | How Potion Notes 2hs is listed for Slay the Spire 2. |

<details>
<summary><strong>Deck Planner</strong></summary>

Deck Planner on the Slay the Spire 2 page.

</details>

<details>
<summary><strong>Relic List</strong></summary>

Relic List stays in the Slay the Spire 2 sample.

</details>

<details>
<summary><strong>Potion Notes 2hs</strong></summary>

How Potion Notes 2hs is listed for Slay the Spire 2.

</details>

This Slay the Spire 2 Overview is a written reference for players who want to plan runs before they commit to a path.

It gathers the notes that matter for the game into one place, with the 2026 update reflected throughout. Everything here is text and example settings only, meant to be read on Windows, macOS, or Linux while you play.

No program is offered, no download is provided, and nothing here bypasses or alters the game in any way.

## Deck Planner

The Deck Planner section of this Slay the Spire 2 Overview is where you sketch a deck before a run.

Each entry lists the card name, its cost, and a short example setting such as "upgrade priority: high" or "pick order: 2".

The Deck Planner is about intent, not automation, so you write down the archetype you are aiming for and the cards that support it.

For this game, the planner also notes which cards pair well with the relics you expect to see.

## Relic List

The Relic List is a plain catalogue of relics with a one-line note on when each one shines.

In this Slay the Spire 2 Overview, every relic entry carries an example setting like "boss relic: consider" or "early pickup: yes".

The Relic List helps you compare what you already hold against what the next floor might offer. Because the game changes between updates, the Relic List is reviewed for 2026 and kept to text descriptions only.

## Potion Notes 2hs

Potion Notes 2hs collects short reminders about potion timing. Each note is a sentence or two, with example settings such as "hold for elite: yes" or "use before boss: no".

Potion Notes 2hs is deliberately brief so you can scan it mid-run on Windows, macOS, or Linux. This part of the Slay the Spire 2 Overview stays descriptive and never suggests anything beyond reading the notes.

## Using This Overview

The Slay the Spire 2 Overview works best when you read it before a session and keep it open as a reference.

The Deck Planner, Relic List, and Potion Notes 2hs all follow the same idea: written notes, example settings, and nothing that runs alongside the game.

The page is updated for 2026 and written to be useful on Windows, macOS, and Linux alike.

## Scope

This is a notes page for Slay the Spire 2 only. The Overview, Deck Planner, Relic List, and Potion Notes 2hs are text references. There is no program, no download, and no skip described here, and the notes are intended to be read rather than executed.

## Words people use for Slay the Spire 2. Mark sezy.

A short query still lands on this Slay the Spire 2 page. Mark mhbh.

- Slay the Spire 2 menu. Mark 5q3g.
- Slay the Spire 2 updated 2026. Mark dn5s.

On the page that means Deck Planner, Relic List, Potion Notes 2hs.

## Code and configs

### Profile

```json
{
  "repo": "slay-the-spire-2-overview",
  "build": "t7ys-ad8a1b",
  "channel": "community",
  "game": "Slay the Spire 2",
  "overlay": {
    "hotkey": "F6",
    "scale": 1.40,
    "opacity": 0.74,
    "tick_ms": 22
  },
  "modules": {
    "deck_planner": {"enabled": true, "weight": 5},
    "relic_list": {"enabled": true, "weight": 4},
    "potion_notes_2hs": {"enabled": false, "weight": 9},
    "map_radar": {"enabled": true, "weight": 7}
  },
  "local_api": "http://127.0.0.1:47059/status"
}
```

### Notes

```python
# configs/load_profile.py  — build t7ys-ad8a1b
import json
from pathlib import Path

PROFILE = Path("configs") / "slay-the-spire-2-overview.json"

def load_profile(path=PROFILE):
    return json.loads(path.read_text(encoding="utf-8"))

def active_modules(data):
    mods = data.get("modules") or {}
    return [key for key, cfg in mods.items() if cfg.get("enabled")]

if __name__ == "__main__":
    profile = load_profile()
    wanted = {"deck_planner", "relic_list", "potion_notes_2hs"}
    turned_on = [item for item in active_modules(profile) if item in wanted]
    print("Slay the Spire 2 community", profile.get("build", "t7ys-ad8a1b"))
    print("on:", ", ".join(turned_on) or "none")
```

### Local ini

```ini
; slay-the-spire-2-overview.ini  — do not commit local overrides
[overlay]
hotkey=F6
scale=1.40
opacity=0.74
tick_ms=22

[safety]
read_only=true
writes_game_files=false
client_version_pin=3.0.0

[notes]
build=t7ys-ad8a1b
genre=arpg
```

### Layout

```text
slay-the-spire-2-overview/
  LICENCE.md
  configs/
    slay-the-spire-2-overview.json
    slay-the-spire-2-overview.ini
  notes/
    jdxdb-patch.txt
```

### Changelog

- `437031b` split casual and ranked preset files — Map Radar
- `5a701e8` drop unused menu page — Map Radar
- `07f4b9e` retune overlay tick — Potion Notes 2hs
- `31a8e53` retune overlay tick — Relic List
