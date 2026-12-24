# Polzomer

[Русская версия (README на русском)](./README.ru.md)

Current version: **0.1.2** (see [CHANGELOG.md](./CHANGELOG.md)); the skill follows Semantic Versioning.

Author-first AI skill that evaluates and improves the **real human utility and ergonomics** of technical and non-fiction articles (`0..10`) instead of chasing AI detectors. Adapts automatically to the language of the article and includes dedicated pre-flight tools for Habr (`[★]` profiled hubs, `<anchor>` TOC, header & cover checks).

> Requires a strong reasoning model (recommended: `DeepSeek-V4.1-Flash-1214` class or higher).

## Install

### One-line install (recommended)

```bash
# Cross-agent CLI (Claude Code, Codex, Gemini CLI, Antigravity, Cursor, OpenCode, ...)
npx skills add sukamenev/polzomer -g

# Or via GitHub CLI
gh skill install sukamenev/polzomer
```

*(Omit `-g` in `npx skills add` to install into the current project only. Or clone and run `./install.sh` for manual symlink setup. For web chats without agent skills, copy the standalone prompt from [`PROMPT.md`](./PROMPT.md).)*

## Commands

| Command | What it does |
|---|---|
| `polzomer [file]` *(or `score`)* | Shows bold **`Q / 10`**, core takeaway, and plain-language weak spots to fix (no raw letter dump). |
| `polzomer review [file]` | Detailed section-by-section editorial recommendations to raise the score. |
| `polzomer tune [file]` *(or `fix`)* | Sharpens the draft, cutting water, AI filler, and unexamined config ballast while keeping the author's voice (`Q` before → after). |
| `polzomer habr [file]` | Habr pre-flight check: header, cover warning, `#`/`##` headings, clean links, `<anchor>` TOC, `[★]` profiled-hub bar, plus recommendations for format, difficulty level, tags, and target audience. |
| `polzomer hubs [file]` | Picks 1–5 genuinely matching Habr hubs from the bundled 439-hub catalog (`[★]` marked). |
| `polzomer tune_habr [file]` | Tunes the draft for Habr, adding missing title, annotation, 1–5 hubs, and a nested `<anchor>` TOC for long posts; also recommends format, difficulty level, tags, and target audience. |
| `polzomer compare <old> <new>` | Compares two revisions and verifies no facts, caveats, or author voice were lost. |

## Scoring Model (Internal)

```text
C = (A + F + 2N + 2T + 4P) / 10
Q = min(10, max(0, C - (10 - E) / 5 - (m · W / 100) / 5 + (H - J) / 4))
```

Measures urgency (`A`), current applicability (`F`), added value (`N`, negative for rehashes and routine config dumps), evidence rigor (`T`), reader shift (`P`), human ergonomics (`E`), wasted minutes (`m · W / 100`), helpful author humor (`H`), and presentation irritation (`J`). Full rubric: [`SKILL.md`](./SKILL.md).

## License

MIT © Sergey Kamenev (`sukamenev` / `inetstar`)
