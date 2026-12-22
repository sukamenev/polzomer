# Polzomer (`polzomer`)

**Author-first AI skill for measuring and improving article utility (`Q` 0..10) instead of chasing AI detectors.**  
*Скилл для авторов: оценивает реальную пользу и эргономику статьи в любой агентской среде (и помогает подготовить черновик под профильные `*`-хабы Хабра).*

---

## Why Polzomer / Зачем это нужно

AI text detectors punish clean structure, em-dashes, and summary lines while letting rehashed news and LLM-padded config dumps pass. **Polzomer** uses a strong LLM (recommended: `DeepSeek-V4.1-Flash-1214` class or higher) as a demanding technical editor that answers two questions for the author:
1. **What does the target reader gain from this article?**
2. **How many minutes of the reader's life can be saved without losing a single useful fact or the author's voice?**

It works on articles in **any language** (automatically adapting its output and style checks to the language of the draft) and includes dedicated pre-flight modes for **Habr** authors with a built-in catalog of all **439 Habr hubs** (including `[★]` profiled-hub markers).

---

## Formula / Формула пользы `Q`

```text
    A + F + 2N + 2T + 4P
C = ────────────────────
             10

        10 − E      V      H − J
Q = C − ──────  −  ───  +  ─────     (clipped to 0..10)
          5         5        4
```

- `A` (`0..10`) — problem urgency for the target niche (niche size does not lower `A`)
- `F` (`0..10`) — current applicability of versions, commands, and assumptions
- `N` (`−10..+10`) — added value & novelty (negative for news rehashes, borrowed meme roundups, and routine *"I ran model A on engine X"* config dumps that break no technical barrier and cover no new tool)
- `T` (`0..10`) — rigor & evidence (penalizes sweeping generalizations and unexamined LLM-padded config ballast; rewards honest reproducible single-case findings with a *Needs verification* note instead of cutting `T`)
- `P` (`0..10`) — practical or cognitive shift in what the reader can now do or explain
- `E` (`0..10`) — reading & reuse ergonomics (penalizes both walls of text / code screenshots and low-density decorative AI tables or scattered inline bolding)
- `V = m · W / 100` — wasted reading minutes (`m` = reading time in minutes, `W` = cuttable percentage `0..90%`)
- `H` (`0..2`) — helpful author humor (`+0.5` max; `0` is not a flaw)
- `J` (`0..4`) — presentation irritation: clickbait, condescension, empty rhetorical questions, pushy promos (`−1.0` max)

---

## Commands / Команды

You can invoke `polzomer` with short commands or natural-language prompts in any language:

| Command | Description |
|---|---|
| `polzomer [file]` *(or `polzomer score`)* | Score `Q` (`0..10`), show wasted minutes `V`, reader takeaway, and what can be cut. Does not edit files. |
| `polzomer review [file]` | Full score + section-by-section recommendations to raise `Q` (also warns if `Хабы:` is missing in a Habr draft). |
| `polzomer tune [file]` *(alias: `fix`)* | Sharpen structure and remove water, AI clichés, decorative tables, and unexamined config ballast while preserving author voice, numbers, and code (`Q` before → after). |
| `polzomer habr [file]` | **Habr author pre-flight:** checks `Название:`, `Хабы:`, `Аннотация:`, cover image, `#`/`##` heading levels, and TOC on long posts; scores `N`/`P` at `[★]` profiled-hub specialist bar; flags profiled-hub mismatch (`−1..−3`) and Habr markup issues. |
| `polzomer hubs [file]` | Pick **1 to 5** genuinely matching Habr hubs (fewer if fewer truly fit) from the bundled 439-hub catalog with `[★]` profiled markers. |
| `polzomer tune_habr [file]` *(or `tune habr`)* | Tune draft for Habr: ensures `Название:`, inserts 1–5 matching `Хабы:` if missing, auto-generates `Аннотация:` with a subtle hook if missing, warns on missing cover image, normalizes `#`/`##` headings, and adds an `<anchor>` Table of Contents for long articles. |
| `polzomer compare <old> <new>` | Compare two revisions by `Q` and verify no facts, caveats, or author voice were lost. |

Using a web chat instead of a CLI agent? Grab the ready-to-paste prompt in [`PROMPT.md`](./PROMPT.md).

---

## Installation / Установка

Clone the repository and run `./install.sh` (automatically links `polzomer` into Claude Code, Codex CLI, Google Antigravity / Gemini CLI, Cursor, OpenCode, Kiro, Pi, and Kimi Code):

```bash
git clone https://github.com/sukamenev/polzomer.git
cd polzomer
./install.sh
```

Or link manually into a specific agent or project (`.agents/skills/polzomer`):

```bash
mkdir -p ~/.claude/skills && ln -sfn "$PWD" ~/.claude/skills/polzomer
mkdir -p ~/.codex/skills && ln -sfn "$PWD" ~/.codex/skills/polzomer
mkdir -p ~/.gemini/config/skills && ln -sfn "$PWD" ~/.gemini/config/skills/polzomer
mkdir -p ~/.cursor/skills && ln -sfn "$PWD" ~/.cursor/skills/polzomer
```

---

## License

MIT © Sergey Kamenev (`inetstar` / `sukamenev`)
