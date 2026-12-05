#!/usr/bin/env bash
set -euo pipefail

curl -X POST "${AIRBOX_API_URL:-https://api.airbox.kz}"/v1/messages \
  -H "Authorization: Bearer ${AIRBOX_API_KEY:?set AIRBOX_API_KEY}" \
  -H "Idempotency-Key: order-1042" \
  -H "Content-Type: application/json" \
  -d '{
    "to": "+77011234567",
    "channel": "whatsapp",
    "type": "text",
    "text": {
        "body": "Hello! Your order #1042 is ready, and you can pick it up today until 8 pm."
    }
}'
