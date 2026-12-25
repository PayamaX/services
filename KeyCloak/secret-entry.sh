#!/bin/sh
set -e

read_secret() {
	path="$1"
	if [ ! -r "$path" ]; then
		echo "Missing secret file: $path" >&2
		exit 1
	fi
	value=$(tr -d '\r' < "$path")
	if [ -z "$value" ]; then
		echo "Secret file is empty: $path" >&2
		exit 1
	fi
	printf '%s' "$value"
}

export KC_DB_PASSWORD="$(read_secret /run/secrets/pg_kc_owner_password)"
export KC_BOOTSTRAP_ADMIN_PASSWORD="$(read_secret /run/secrets/kc_admin_password)"

exec /opt/keycloak/bin/kc.sh "$@"
