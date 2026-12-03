#!/usr/bin/env bash
set -euo pipefail

base_url="$1"
revision="$2"
headers="$(mktemp)"
body="$(mktemp)"
trap 'rm -f "$headers" "$body"' EXIT

for ((attempt = 1; attempt <= 80; attempt++)); do
  if curl --fail --silent --max-time 10 --dump-header "$headers" \
       --output "$body" "$base_url/api/saludo/Azure" &&
     tr -d '\r' < "$headers" | grep -iFxq "X-App-Revision: $revision" &&
     jq -e '.mensaje | startswith("Hola, Azure!")' "$body" > /dev/null; then
    printf 'HTTP 200 | revisión %s\n' "$revision"
    jq . "$body"
    exit 0
  fi
  if (( attempt == 1 || attempt % 10 == 0 )); then
    printf 'Esperando la revisión %s (intento %s).\n' "$revision" "$attempt"
  fi
  sleep 5
done

echo "La API no respondió con la revisión solicitada." >&2
exit 1
