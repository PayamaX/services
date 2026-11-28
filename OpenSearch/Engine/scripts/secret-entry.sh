#!/bin/bash
set -euo pipefail

secret=/run/secrets/opensearch_password
if [ ! -r "$secret" ]; then
	echo "Missing secret file: $secret" >&2
	exit 1
fi

value=$(tr -d '\r' < "$secret")
if [ -z "$value" ]; then
	echo "Secret file is empty: $secret" >&2
	exit 1
fi

export PAX_OS_EG_PWD="$value"

/usr/local/bin/update-opensearch-password.sh
unset PAX_OS_EG_PWD

exec /usr/share/opensearch/opensearch-docker-entrypoint.sh "$@"
