#!/usr/bin/env bash
set -euo pipefail

TARGET_FILE="/usr/share/opensearch/config/opensearch-security/internal_users.yml"

if [ -z "${PAX_OS_EG_PWD:-}" ]; then
    echo "PAX_OS_EG_PWD is missing"
    exit 1
fi

PASSWORD="$PAX_OS_EG_PWD"

SCORE=$(node -e "
const zxcvbn = require('zxcvbn');
const password = process.argv[1];
console.log(zxcvbn(password.trim()).score);
" "$PASSWORD")

echo "Password strength score: $SCORE"

if [ "$SCORE" -ne 4 ]; then
    echo "Password too weak"
    exit 1
fi

echo "Generating OpenSearch hash..."

HASH=$(
    /usr/share/opensearch/plugins/opensearch-security/tools/hash.sh \
    -p "$PASSWORD"
)

HASH=$(echo "$HASH" | tr -d '\r\n')

if [ -z "$HASH" ]; then
    echo "Hash generation failed"
    exit 1
fi

echo "Generated hash successfully"


CURRENT_HASH=$(grep -E '^[[:space:]]*hash:' "$TARGET_FILE" | head -1 | sed 's/.*hash:[[:space:]]*//')

if [ -z "$CURRENT_HASH" ]; then
    echo "hash field not found"
    exit 1
fi


echo "Current hash: $CURRENT_HASH"
echo "New hash:     $HASH"


sed -i -E "s|^([[:space:]]*hash:).*|\1 ${HASH}|" "$TARGET_FILE"


WRITTEN_HASH=$(grep -E '^[[:space:]]*hash:' "$TARGET_FILE" | head -1 | sed 's/.*hash:[[:space:]]*//')


if [ "$WRITTEN_HASH" != "$HASH" ]; then
    echo "Hash verification failed"
    echo "Expected: $HASH"
    echo "Found:    $WRITTEN_HASH"
    exit 1
fi


if [ "$CURRENT_HASH" = "$HASH" ]; then
    echo "Hash already up to date"
else
    echo "Hash updated successfully"
fi