#!/bin/bash

# -----------------------------
# CONFIG
# -----------------------------
BASE_URL="https://pindora.fi/monoma_opastinsilta/551b"
PIN="4003"

COOKIE_JAR="/tmp/pindora_cookies.txt"

# -----------------------------
# 1. GET the page (required to obtain a valid session + CSRF cookies)
# -----------------------------
echo "[*] Initializing session..."
curl -s -c "$COOKIE_JAR" "$BASE_URL" > /dev/null

# -----------------------------
# 2. POST the PIN
# -----------------------------
echo "[*] Sending PIN..."
RESPONSE=$(curl -s \
    -b "$COOKIE_JAR" \
    -c "$COOKIE_JAR" \
    -H "Content-Type: application/json" \
    -X POST "$BASE_URL/pin" \
    -d "{\"pin\":\"$PIN\"}"
)

echo "Server response:"
echo "$RESPONSE"
echo

# -----------------------------
# 3. (Optional) Follow next step after PIN is accepted
# Pindora will respond with JSON describing next actions
# -----------------------------

# Cleanup cookies?
# rm -f "$COOKIE_JAR"
