#!/usr/bin/env bash
# Usage: bash test-mail.sh your@email.com
EMAIL="${1:?Usage: bash test-mail.sh your@email.com}"
CATS=(physical physical physical cognitive cognitive cognitive social social social emotional emotional emotional systemic systemic systemic playful playful playful playful playful)
ANSWERS=""
for c in "${CATS[@]}"; do ANSWERS+="{\"category\":\"$c\",\"answer\":3},"; done
ANSWERS="${ANSWERS%,}"
curl -i -X POST http://localhost:3000/send-results \
  -H "Content-Type: application/json" \
  -d "{\"firstName\":\"Test\",\"email\":\"$EMAIL\",\"answers\":[$ANSWERS]}"
echo
