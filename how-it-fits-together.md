# How It Fits Together

Three AI surfaces, three instruction sources. Read this first. It explains where each file lives, how the layers stack, and why nothing conflicts.

## The three surfaces

### Desktop agent

Reads its instruction file automatically at the start of every session. Point it at the master [writing-style.md](./writing-style.md) (plus any project-specific context you keep alongside it). Always on, no action needed once it's in place.

Typical path: a `.claude` folder inside your mounted workspace, with the rules in `CLAUDE.md`.

### Command-line tool

Reads a global file that applies to every session no matter the folder. Use [claude-code-global.md](./claude-code-global.md) as that global baseline.

Setup:
1. Open your terminal.
2. Run `mkdir -p ~/.claude`
3. Copy the global file to `~/.claude/CLAUDE.md`

If you also keep a project-level instruction file inside a working folder, the tool reads that too, and the project file wins for that folder. No conflict: the global file is a lighter version of the same rules, and the project file only adds specificity on top.

### Chat app

Reads two text fields in settings. Paste the blocks from [claude-chat-instructions.md](./claude-chat-instructions.md). These apply to every chat and persist until you change them. They cannot read files from your machine, so they carry only what you paste, which is why they run leaner.

## The hierarchy

When two sources could apply, this is the order of precedence:

```
Project-level file  >  Desktop agent file  >  CLI global file  >  Chat app fields
```

More specific beats more general. A project file tuned to one brand overrides the broad personal baseline. The chat app sits at the bottom because it's the most general and the most constrained on length.

## Why nothing fights

The only place a real conflict could come from is the global CLI file disagreeing with a project-level file. It does not happen here, because the global file is a condensed version of the same rules and the project file only adds detail. Same philosophy, different resolution.

| Surface | Source | Scope |
|---|---|---|
| Desktop agent | Workspace `.claude/CLAUDE.md` | That workspace |
| CLI (global) | `~/.claude/CLAUDE.md` | Every CLI session |
| CLI (project) | Project folder `.claude/CLAUDE.md` | Overrides global for that folder |
| Chat app | Settings, custom instructions | Every chat |

## Keeping it in sync

When you change the banned-word list or the tone rules, update all three sources so they stay aligned. Treat the master writing-style file as the canonical version and bring the condensed CLI and chat versions in line with it.
