---
name: md-to-html
description: Convert Markdown documents into self-contained, styled HTML for the user to read. Use whenever the user asks to "open as html", "render as html", "view this as html", "convert to html", or wants to read a markdown deliverable in the browser. Source remains markdown (the single source of truth); HTML is a disposable view. Do NOT use for documents that are meant for ongoing edit/iteration (design notes, drafts, copy-paste form text) — those stay in markdown only.
---

# md-to-html

User preference: documents meant **for reading** (status reports, dashboards, summaries, deliverables) are authored in Markdown and converted to HTML on demand. Markdown is the source of truth; HTML is a disposable view. Documents meant **for back-and-forth edits** (design notes, copy-paste-ready content for forms, drafts under review) stay in Markdown — do not produce HTML for those.

## The script

```bash
~/.claude/skills/md-to-html/scripts/md2html.sh [--open] [--out-dir DIR] FILE.md [FILE2.md ...]
```

| Flag | Effect |
|---|---|
| `--open` | After conversion, open every output in Google Chrome. |
| `--out-dir DIR` | Write outputs to `DIR` instead of next to each source file. |

Outputs are named `<basename>.html` and are **self-contained** (CSS embedded via pandoc `--embed-resources`). You can share a single `.html` file with no companion files.

## Stylesheet

Shared CSS lives at `~/.claude/skills/md-to-html/assets/style.css`. It handles tables (alternating rows, borders), headings (color, underline for h1/h2), code blocks (mono, light bg), blockquotes (left accent bar, soft amber bg), and print media.

To customize: edit `assets/style.css` once — every subsequent conversion picks it up.

## Typical invocations

```bash
# Single file, write HTML next to it:
~/.claude/skills/md-to-html/scripts/md2html.sh REPORT.md

# Multiple files, open all in Chrome after:
~/.claude/skills/md-to-html/scripts/md2html.sh --open README.md PAKET_STATUS.md

# Stash outputs in a separate directory:
~/.claude/skills/md-to-html/scripts/md2html.sh --out-dir /tmp/html_view --open *.md
```

## Prerequisites

- `pandoc` (script checks at startup, errors with install hint if missing).
- `google-chrome` (only for `--open` — script warns and continues if missing).
