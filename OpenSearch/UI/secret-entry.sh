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

export OPENSEARCH_PASSWORD="$value"

exec /usr/share/opensearch-dashboards/opensearch-dashboards-docker-entrypoint.sh "$@"
