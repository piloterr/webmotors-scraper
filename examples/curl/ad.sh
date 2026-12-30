#!/usr/bin/env bash
# Webmotors Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/webmotors/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.webmotors.com.br/comprar/audi/q5/20-45-tfsi-gasolina-s-line-black-quattro-s-tronic/4-portas/2024/82104020
