# md-to-html

A Claude Code Agent Skill that converts Markdown documents into self-contained, styled HTML for reading in the browser.

The pattern: Markdown is the single source of truth (easy to edit, version, diff). HTML is a disposable view generated on demand whenever you actually want to *read* the document — status reports, summaries, briefings, dashboards, deliverables. The skill triggers automatically when you ask Claude to "open as HTML", "render as HTML", or "convert to HTML".

## What it does

- Single command turns one or more `.md` files into `.html` files.
- Output is **self-contained**: pandoc embeds the stylesheet, so each `.html` is a single shareable file with no companion assets.
- Optional `--open` flag opens the result in Google Chrome.
- Optional `--out-dir` flag stashes outputs in a separate directory instead of next to the source.

## Installation

This is an [Agent Skill](https://docs.anthropic.com/en/docs/agents-and-tools/agent-skills/overview) for [Claude Code](https://claude.com/claude-code).

Clone into your skills directory:

```bash
git clone https://github.com/andremoreira73/md-to-html.git ~/.claude/skills/md-to-html
```

Make the script executable:

```bash
chmod +x ~/.claude/skills/md-to-html/scripts/md2html.sh
```

### Prerequisites

- `pandoc` (the script checks at startup):
  ```bash
  sudo apt install pandoc    # Debian/Ubuntu
  brew install pandoc        # macOS
  ```
- `google-chrome` (only needed for `--open`).

## Usage

Once installed, Claude Code picks up the skill automatically. Ask Claude things like:

- "open this report as HTML"
- "render REPORT.md so I can read it"
- "convert these notes to HTML and open them"

Or invoke the script directly:

```bash
# Single file, write HTML next to it
~/.claude/skills/md-to-html/scripts/md2html.sh REPORT.md

# Multiple files, open all in Chrome after
~/.claude/skills/md-to-html/scripts/md2html.sh --open README.md STATUS.md

# Stash outputs in a separate directory
~/.claude/skills/md-to-html/scripts/md2html.sh --out-dir /tmp/html_view --open *.md
```

## When NOT to use this skill

The skill is for documents you want to **read**. For documents you're co-authoring with Claude (design notes, drafts, copy-paste-ready form text), keep things in Markdown only — generating an HTML mirror just creates drift between the two formats.

## Customizing the look

Edit `assets/style.css` — every subsequent conversion picks up the changes. The default stylesheet covers tables, headings, code blocks, blockquotes, links, and print media.

## Layout

```
md-to-html/
├── SKILL.md             # Skill manifest (Claude reads this)
├── scripts/md2html.sh   # The converter
└── assets/style.css     # Shared stylesheet, embedded into every output
```

## License

MIT — see [LICENSE](LICENSE).
