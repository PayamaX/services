#!/bin/bash
set -e

read_secret() {
	local path="$1"
	local value
	if [ ! -r "$path" ]; then
		echo "Missing secret file: $path" >&2
		exit 1
	fi
	value="$(cat "$path")"
	value="${value%$'\r'}"
	if [ -z "$value" ]; then
		echo "Secret file is empty: $path" >&2
		exit 1
	fi
	printf '%s' "$value"
}

ddl_fw_pwd="$(read_secret /run/secrets/pg_pax_ddl_fw_password)"

echo "Running Flyway migrations..."

flyway \
    -X \
    -url="jdbc:postgresql://localhost:5432/pax" \
    -user="pax_ddl_fw" \
    -password="$ddl_fw_pwd" \
    -locations="filesystem:/migrations" \
    migrate

echo "Flyway completed."
