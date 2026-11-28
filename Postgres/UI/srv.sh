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

pgpass_escape() {
	printf '%s' "$1" | sed 's/\\/\\\\/g; s/:/\\:/g'
}

mkdir -p /var/lib/pgadmin
passfile=/var/lib/pgadmin/.pgpass
: > "$passfile"
printf '%s\n' "pgdb:5432:*:pg:$(pgpass_escape "$(read_secret /run/secrets/pg_password)")" >> "$passfile"
printf '%s\n' "pgdb:5432:*:pax_owner:$(pgpass_escape "$(read_secret /run/secrets/pg_pax_owner_password)")" >> "$passfile"
printf '%s\n' "pgdb:5432:*:pax_ddl_fw:$(pgpass_escape "$(read_secret /run/secrets/pg_pax_ddl_fw_password)")" >> "$passfile"
printf '%s\n' "pgdb:5432:*:pax_dml_api:$(pgpass_escape "$(read_secret /run/secrets/pg_pax_dml_api_password)")" >> "$passfile"
printf '%s\n' "pgdb:5432:*:kc_owner:$(pgpass_escape "$(read_secret /run/secrets/pg_kc_owner_password)")" >> "$passfile"
chmod 600 "$passfile"

exec /entrypoint.sh
