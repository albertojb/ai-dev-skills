#!/usr/bin/env bash
# Design slop guards. Copy to scripts/design-guards.sh and run from your check command.
# Usage: bash scripts/design-guards.sh [src-dir]   (default: src)
# Each failure says what is wrong and what to do instead. Edit patterns to fit your stack.
set -u
SRC="${1:-src}"
fail=0
GLOBS=(--glob '*.{tsx,jsx,ts,js,html,vue,svelte,astro,css,scss}' --glob '!node_modules' --glob '!dist' --glob '!build' --glob '!**/*.test.*')

guard() { # pattern, message
  local hits
  hits=$(rg -n "${GLOBS[@]}" -e "$1" "$SRC" 2>/dev/null)
  if [ -n "$hits" ]; then
    echo "$hits" | head -5
    echo "DESIGN GUARD: $2"; echo; fail=1
  fi
}

guard 'bg-clip-text[^"]*text-transparent|text-transparent[^"]*bg-clip-text|-webkit-background-clip:\s*text' \
  "Gradient text. Use weight or size for emphasis."
guard 'from-(purple|violet|indigo|fuchsia)-[0-9]+[^"]*(to|via)-(blue|pink|purple|violet|cyan)-[0-9]+' \
  "Purple-blue gradient. Pick one accent color from DESIGN.md."
guard 'uppercase[^"]*tracking-(wider|widest)[^"]*text-(xs|sm)|text-(xs|sm)[^"]*uppercase[^"]*tracking-(wider|widest)' \
  "Looks like an eyebrow label above a heading. Delete it; the heading does the job."
guard 'border-l-(4|8)\b|border-left:\s*([3-9]|[1-9][0-9])px' \
  "Thick colored left border. Use spacing or a background tint instead."
guard 'shadow-\[0_0_[0-9]+px|box-shadow:\s*0\s+0\s+[0-9]+px[^;]*(rgba?\(|#)' \
  "Glow halo. Real shadows have an offset and soft blur, or none."
guard '>[[:space:]]*(✨|🚀|⚡|🔥|💡|✅|🎯|📈|🧠|🤖)' \
  "Emoji used as an icon. Use one icon library with one stroke weight."
guard 'lorem ipsum|Streamline your workflow|Supercharge your|Unlock the power' \
  "Placeholder or filler copy. Use the product's real words."

# Font mixing: count distinct font families declared in CSS and Tailwind config.
fonts=$(rg -o --no-filename "${GLOBS[@]}" --glob '*.{css,scss}' -e "font-family:\s*['\"]?[A-Za-z][A-Za-z0-9 ]+" "$SRC" . 2>/dev/null \
  | sed -E "s/font-family:\s*['\"]?//" | sed -E 's/ +$//' \
  | grep -viE '^(inherit|initial|var|system-ui|sans-serif|serif|monospace|ui-|-apple)' | sort -u)
n=$(printf '%s\n' "$fonts" | grep -c . || true)
if [ "$n" -gt 3 ]; then
  echo "$fonts"
  echo "DESIGN GUARD: $n font families declared. Max two (headings, text) plus one mono for code or data."; echo; fail=1
fi

[ $fail -eq 0 ] && echo "design guards: pass"
exit $fail
