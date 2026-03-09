#!/usr/bin/env bash
# Claude Code status line script
# Reads JSON from stdin and outputs a formatted status line

input=$(cat)

# Use jq if available, otherwise fall back to basic parsing
if command -v jq >/dev/null 2>&1; then
    model=$(printf '%s' "$input" | jq -r '.model.display_name // "Claude"')
    cwd=$(printf '%s' "$input" | jq -r '.workspace.current_dir // .cwd // ""')
    used=$(printf '%s' "$input" | jq -r '.context_window.used_percentage // ""')
else
    # Fallback: extract values without jq using sed
    model=$(printf '%s' "$input" | sed -n 's/.*"display_name"\s*:\s*"\([^"]*\)".*/\1/p' | head -1)
    cwd=$(printf '%s' "$input" | sed -n 's/.*"current_dir"\s*:\s*"\([^"]*\)".*/\1/p' | head -1)
    used=$(printf '%s' "$input" | sed -n 's/.*"used_percentage"\s*:\s*\([0-9.]*\).*/\1/p' | head -1)
    [ -z "$model" ] && model="Claude"
fi

# Get just the last folder name from cwd
if [ -n "$cwd" ]; then
    dirname=$(basename "$cwd")
else
    dirname=""
fi

# Build context info
if [ -n "$used" ] && [ "$used" != "null" ]; then
    # Round to integer
    used_int=$(printf "%.0f" "$used" 2>/dev/null || echo "$used")
    ctx_info="Ctx: ${used_int}%"
else
    ctx_info=""
fi

# Build the output line (colors will be dimmed by Claude Code)
if [ -n "$dirname" ] && [ -n "$ctx_info" ]; then
    printf "\033[36m%s\033[0m  \033[33m%s\033[0m  \033[32m%s\033[0m" \
        "$model" "$dirname" "$ctx_info"
elif [ -n "$dirname" ]; then
    printf "\033[36m%s\033[0m  \033[33m%s\033[0m" "$model" "$dirname"
else
    printf "\033[36m%s\033[0m" "$model"
fi
