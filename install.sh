#!/usr/bin/env bash
# Links this repository's entry points and subagents into ~/.claude/.
#
# Claude Code finds skills by reading ~/.claude/skills/*/SKILL.md and subagents
# by parsing frontmatter from ~/.claude/agents/*.md. A macOS Finder alias is a
# bookmark record the Finder resolves and open(2) does not, so an alias at those
# paths yields a non-directory for the first and bookmark bytes for the second,
# and the skill is simply absent from the session index. Symlinks resolve.
#
# Every link is read back after it is created. An unread link is not an install.

set -uo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE="${CLAUDE_HOME:-$HOME/.claude}"

SKILLS=(analysis-agent dev-agent)
AGENTS=(implementer.md merge-resolver.md)

failed=0

link() {
	local src="$1" dst="$2"

	if [ ! -e "$src" ]; then
		printf 'MISSING  %s (nothing in the repository to link)\n' "$src"
		failed=1
		return
	fi

	if [ -e "$dst" ] || [ -L "$dst" ]; then
		printf 'removed  %-44s %s\n' "$dst" "$(file -b "$dst")"
		rm -rf "$dst"
	fi

	mkdir -p "$(dirname "$dst")"
	ln -s "$src" "$dst"
}

check() {
	local dst="$1" probe="$2"

	if [ -r "$probe" ] && head -n 1 "$probe" >/dev/null 2>&1; then
		printf 'ok       %-44s -> %s\n' "$dst" "$(readlink "$dst")"
	else
		printf 'FAILED   %-44s cannot read %s\n' "$dst" "$probe"
		failed=1
	fi
}

for name in "${SKILLS[@]}"; do
	dst="$CLAUDE/skills/$name"
	link "$REPO/skills/$name" "$dst"
	check "$dst" "$dst/SKILL.md"
done

for name in "${AGENTS[@]}"; do
	dst="$CLAUDE/agents/$name"
	link "$REPO/agents/$name" "$dst"
	check "$dst" "$dst"
done

if [ "$failed" -ne 0 ]; then
	printf '\nInstall failed. Start no session against this state.\n' >&2
	exit 1
fi

printf '\nInstalled. Restart Claude Code, then confirm the skills and the subagents are listed.\n'
