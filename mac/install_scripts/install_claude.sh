#!/bin/bash

source "$(dirname "$0")/declarations.sh"

CLAUDE_DIR="$HOME/.claude"
IMPORT_LINE="@$SHARED_DIR/claude/CLAUDE.md"

# official native installer, puts the binary in ~/.local/bin
if ! command -v claude >/dev/null 2>&1 && [ ! -x "$HOME/.local/bin/claude" ]; then
    run_silent "Installing Claude Code" bash -c "curl -fsSL https://claude.ai/install.sh | bash"
fi

mkdir -p "$CLAUDE_DIR"

# Import the shared profile instead of linking it: omc-setup rewrites
# ~/.claude/CLAUDE.md with its own block, which must not end up in the repo
if ! { [ -f "$CLAUDE_DIR/CLAUDE.md" ] && grep -qxF "$IMPORT_LINE" "$CLAUDE_DIR/CLAUDE.md"; }; then
    { echo "$IMPORT_LINE"; echo; if [ -f "$CLAUDE_DIR/CLAUDE.md" ]; then cat "$CLAUDE_DIR/CLAUDE.md"; fi; } > "$CLAUDE_DIR/CLAUDE.md.tmp" \
        && mv "$CLAUDE_DIR/CLAUDE.md.tmp" "$CLAUDE_DIR/CLAUDE.md" \
        || error "Failed to import Claude profile"
fi

# Seed only: OMC adds setup metadata to this file, keep it out of the repo
[ -f "$CLAUDE_DIR/.omc-config.json" ] || \
    cp "$SHARED_DIR/claude/omc-config.json" "$CLAUDE_DIR/.omc-config.json" || error "Failed to install OMC config"

exit $error_counter
