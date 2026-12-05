#!/bin/sh
set -e
if [ -z "$UUID" ]; then echo "UUID env var is required" >&2; exit 1; fi
sed "s|\${UUID}|$UUID|g" /app/config.json.template > /app/config.json
exec /app/xray run -config /app/config.json
