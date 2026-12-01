#!/usr/bin/env bash
set -euo pipefail

http POST https://crm.fintelligence.kz/api/v1/messages \
  "Authorization:Bearer YOUR_API_KEY" \
  "Idempotency-Key:order-1042" \
  "Content-Type:application/json" \
  <<< '{
    "to": "+77011234567",
    "channel": "whatsapp",
    "type": "text",
    "text": {
        "body": "Hello! Your order #1042 is ready, and you can pick it up today until 8 pm."
    }
}'
