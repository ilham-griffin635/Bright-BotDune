# Bright BotDune

A small Bash preflight utility for the Bright-BotDune repository. Checks that the three project files exist, are readable, and are nonempty. Uses only Bash builtins; it does not modify files.

| Item | Details |
| --- | --- |
| Maintainer | Julia Myers, Bogor |
| Requirement | Bash 3.2+ |
| `tool.sh` | Project checks and CLI entry point |
| `.gitignore` | Local logs, temporary files, and editor clutter |
| `README.md` | Usage and project overview |

## Usage

Run from the repository root:

```bash
bash tool.sh
bash tool.sh check /path/to/Bright-BotDune
bash tool.sh help
```

Without a directory argument, checks the current working directory, not the script's directory. Quote paths containing spaces.

Exit codes: `0` checks passed or help shown; `1` a required file failed a check; `2` invalid arguments or directory. This is a layout check, not a syntax or security audit.
