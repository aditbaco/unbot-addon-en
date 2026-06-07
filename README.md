# UnBot for AzerothCore (English)

A World of Warcraft 3.3.5a (WotLK) client addon that gives you an action bar and
UI for controlling **AzerothCore Playerbots** (`mod-playerbots`). It is an English
port of [liyunfan1223/unbot-addon](https://github.com/liyunfan1223/unbot-addon),
which was Chinese-only.

The bot **commands** sent to the server (e.g. `.playerbot bot init=auto`, `follow`,
`attack`, `strategy`) are unchanged — they are the playerbots module's own command
grammar. Only the **user-facing text** (tooltips, window labels, messages, the
strategy editor) was translated.

## Installation

Copy both `UnBot` and `YssBossLoot` into your client's `Interface/AddOns/` folder,
then enable them at the character-select screen.

* `UnBot` — the controller (this is what was ported).
* `YssBossLoot` — a bundled dependency used for item lookups; it already ships
  English (`enUS`) localization and selects locale automatically.

Open the bar in-game by typing `/unbot` in chat. You can also bind hotkeys under
**Key Bindings → Bot Control Action Bar**.

![](docs/display.png)

Summon a bot of a specific class:

![](docs/addclass.png)

## What the English port changed

* **Localization layer** — all translatable strings live in
  [`UnBot/Localization.lua`](UnBot/Localization.lua) as a `UnBotL` table. English
  is the default and the fallback for every client locale; the original Simplified
  / Traditional Chinese strings are kept and used automatically on `zhCN`/`zhTW`
  clients. To add another language, copy the `L_EN` block, translate it, and add a
  branch at the bottom of the file.
* **Fonts** — the original hard-coded a Chinese-only font (`Fonts\ZYHei.ttf`),
  which does not render on Western clients. Lua now uses the global `UnBotFont`
  (`FRIZQT__.TTF` on non-CJK clients, `ZYHei.ttf` on Chinese clients).
* **Class matching** — the strategy editor's `GetClassFlag` compared against
  Traditional-Chinese class names. It now uses the locale-independent class token
  from `UnitClass()` (e.g. `"WARRIOR"`), so it works on any client.
* **Quest-reward parsing** — `CaseNormalWhisperMsg` now recognizes the English
  whisper `Choose reward:` that upstream `mod-playerbots` sends
  (`TalkToQuestGiverAction`), while still accepting the original Chinese text.

## Server-dependent text (may need tuning)

A couple of features parse the text the **bot whispers back**, which comes from the
server module, not the client. They are set to upstream English `mod-playerbots`
wording, but if your server runs a localized or modified module you may need to
adjust:

* The quest-reward trigger string in [`UnBot/UnBot.lua`](UnBot/UnBot.lua)
  (`Choose reward`).
* The action-confirmation filter words in
  [`UnBot/UnBotBags.lua`](UnBot/UnBotBags.lua) (`IsFilterInfo`).

## Known limitation

A handful of **static window-title labels** are defined directly in the `.xml`
files (`text="..."` attributes), which cannot read the Lua locale table. These are
English only. Everything generated from Lua (all tooltips, messages, the strategy
editor, command help) is fully localized.

## Credits

Original addon by **GPD** (liyunfan1223/unbot-addon). English port of the same.
