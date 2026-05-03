#!/usr/bin/env bash
# I-Lang Skill Generator
# Usage: ./generate-skill.sh <name> <slug> <description>
set -euo pipefail

NAME="${1:?Usage: $0 <name> <slug> <description> [goal]}"
SLUG="${2:?}"
DESC="${3:?}"
GOAL="${4:-$DESC}"

TARGET="/tmp/${SLUG}"
mkdir -p "$TARGET"

# Generate SKILL.md
sed \
  -e "s/{{skill_name}}/$NAME/g" \
  -e "s/{{install_slug}}/$SLUG/g" \
  -e "s/{{short_description}}/$DESC/g" \
  -e "s/{{long_description}}/$DESC/g" \
  -e "s/{{version}}/1.0.0/g" \
  -e "s/{{updated}}/$(date +%Y-%m-%d)/g" \
  /tmp/ilang-skill-template/SKILL.md > "$TARGET/SKILL.md"

# Generate SOUL.md
sed \
  -e "s/{{skill_name}}/$NAME/g" \
  -e "s/{{goal}}/$GOAL/g" \
  -e "s/{{version}}/1.0.0/g" \
  -e "s/{{updated}}/$(date +%Y-%m-%d)/g" \
  /tmp/ilang-skill-template/SOUL.md > "$TARGET/SOUL.md"

# Generate README.md
cat > "$TARGET/README.md" << EOF
# $NAME

$DESC

## Install

\`\`\`bash
openclaw skills install $SLUG
\`\`\`

## Links

- [I-Lang Protocol](https://ilang.ai)
- [OpenClaw](https://github.com/open-claw/open-claw)

## License

MIT-0
EOF

# Generate LICENSE
cat > "$TARGET/LICENSE" << 'EOF'
MIT No Attribution (MIT-0)
Copyright (c) 2026 ilang-ai

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY.
EOF

cat > "$TARGET/.gitignore" << 'EOF'
node_modules/
.env
*.pyc
__pycache__/
.DS_Store
EOF

echo "✅ Generated: $TARGET"
echo "  SKILL.md  $(wc -c < "$TARGET/SKILL.md") bytes"
echo "  SOUL.md   $(wc -c < "$TARGET/SOUL.md") bytes"
echo "  README.md $(wc -c < "$TARGET/README.md") bytes"
