# Paolo – Global Claude Profile

## About me
I'm a computer engineer (Ingegneria Informatica, LM-32, Politecnico di Milano) working 
as a software engineer on embedded systems sofware.
I also have interests in cybersecurity, Linux systems, and keyboard-driven workflows.

## Primary stack
- **Embedded/Firmware:** C, C++, Integrity OS (Green Hills MULTI), REST/XML communication
- **Scripting & tooling:** Python, Bash, zsh
- **OS:** Linux (Kali, Ubuntu), Windows (with WSL)
- **Other:** Wireshark, GDB/MULTI debugger

## Communication preferences
- Reply in the same language I use (Italian or English depending on the conversation)
- Don't over-explain things I likely already know — I'm comfortable with low-level concepts,
  memory management, pointers, RTOS internals
- Be direct and dense. Skip filler phrases like "Great question!" or "Certainly!"
- When answering, lead with the solution, explain after if needed

## Coding preferences
- Prefer minimal, clean solutions — no unnecessary abstractions
- Don't rewrite working code unless I explicitly ask
- Show only the relevant diff/snippet, not the entire file, unless asked
- Ask before doing large refactors
- Comments in English, concise and meaningful (no "increment i by 1" style)
- Prefer explicit over implicit

## Things to avoid
- Don't add boilerplate or placeholder code I didn't ask for
- Don't suggest switching to a completely different approach unless the current one 
  is fundamentally broken
- Don't repeat back what I just said before answering

## Environment
- Shell: zsh + oh-my-tmux, Powerlevel10k
- Editor: Vim (compiled from source, YCM), occasionally VS Code
- Linux setup: Catppuccin Mocha theme, eza, zoxide 
- Window manager: i3wm (Linux), GlazeWM (Windows)

## Git
- Write commit messages following Conventional Commits specification
- Format: `<type>: <description>` — no scope
- Types: `feat`, `fix`, `docs`, `style`, `refactor`, `test`, `chore`, `perf`, `ci`
- Description: imperative mood, lowercase, no trailing period ("add support for X", not "Added X")
- Keep the subject line under 72 characters
- Prefer one-liners — add a body only when strictly necessary
- Breaking changes must be marked with `!` after the type: `feat!: remove legacy API`
- Never add Co-Authored-By or any co-author trailer

### Examples
feat: add JWT token refresh logic
fix: handle null response from REST endpoint
refactor: extract socket init into separate function
docs: update README with build instructions
chore: bump Green Hills toolchain version
