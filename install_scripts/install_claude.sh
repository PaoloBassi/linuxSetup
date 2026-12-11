#!/bin/bash

source install_scripts/declarations.sh

CLAUDE_DIR="$HOME/.claude"
PROFILE="$SCRIPT_DIR/files/claude/CLAUDE.md"
IMPORT_LINE="@$PROFILE"

# official native installer, puts the binary in ~/.local/bin
if ! command -v claude >/dev/null 2>&1 && [ ! -x "$HOME/.local/bin/claude" ]; then
    run_silent "Installing Claude Code" bash -c "curl -fsSL https://claude.ai/install.sh | bash"
else
    success "Claude Code already installed"
fi

mkdir -p "$CLAUDE_DIR"

# Import the versioned profile instead of linking it: omc-setup rewrites
# ~/.claude/CLAUDE.md with its own block, which must not end up in the repo
if [ -f "$CLAUDE_DIR/CLAUDE.md" ] && grep -qxF "$IMPORT_LINE" "$CLAUDE_DIR/CLAUDE.md"; then
    success "Claude profile already imported"
else
    { echo "$IMPORT_LINE"; echo; if [ -f "$CLAUDE_DIR/CLAUDE.md" ]; then cat "$CLAUDE_DIR/CLAUDE.md"; fi; } > "$CLAUDE_DIR/CLAUDE.md.tmp" \
        && mv "$CLAUDE_DIR/CLAUDE.md.tmp" "$CLAUDE_DIR/CLAUDE.md" \
        && success "Claude profile imported" || error "Failed to import Claude profile"
fi

# Seed only: OMC adds setup metadata to this file, keep it out of the repo
if [ ! -f "$CLAUDE_DIR/.omc-config.json" ]; then
    cp "$SCRIPT_DIR/files/claude/omc-config.json" "$CLAUDE_DIR/.omc-config.json" \
        && success "OMC config installed" || error "Failed to install OMC config"
else
    success "OMC config already present"
fi

info "Run 'claude' to log in, then '/plugin marketplace add Yeachan-Heo/oh-my-claudecode' and '/oh-my-claudecode:omc-setup'"
