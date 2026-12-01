#!/usr/bin/env bash
set -euo pipefail

wget --quiet --content-on-error --output-document=- \
  --method=POST \
  --header="Authorization: Bearer YOUR_API_KEY" \
  --header="Idempotency-Key: order-1042" \
  --header="Content-Type: application/json" \
  --body-data='{
    "to": "+77011234567",
    "channel": "whatsapp",
    "type": "text",
    "text": {
        "body": "Hello! Your order #1042 is ready, and you can pick it up today until 8 pm."
    }
}' \
  https://crm.fintelligence.kz/api/v1/messages
