#!/usr/bin/env bash
# Depop Product API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./product.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/depop/product" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.depop.com/products/anfuw-nike-dunk-low-panda-sneakers-af6e/
