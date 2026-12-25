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

owner_pwd="$(read_secret /run/secrets/pg_pax_owner_password)"
ddl_fw_pwd="$(read_secret /run/secrets/pg_pax_ddl_fw_password)"
dml_api_pwd="$(read_secret /run/secrets/pg_pax_dml_api_password)"
kc_owner_pwd="$(read_secret /run/secrets/pg_kc_owner_password)"

###############################################################################
# 1. CREATE ROLES + DATABASES
###############################################################################

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" \
	--set=owner_pwd="$owner_pwd" \
	--set=ddl_fw_pwd="$ddl_fw_pwd" \
	--set=dml_api_pwd="$dml_api_pwd" \
	<<'EOSQL'

-- ---------------------------------------------------------------------------
-- Roles
-- ---------------------------------------------------------------------------
CREATE ROLE pax_ddl NOLOGIN;
CREATE ROLE pax_dml NOLOGIN;

CREATE USER pax_owner WITH LOGIN PASSWORD :'owner_pwd' NOSUPERUSER NOCREATEDB;

CREATE USER pax_ddl_fw WITH LOGIN PASSWORD :'ddl_fw_pwd' NOSUPERUSER NOCREATEDB;
GRANT pax_ddl TO pax_ddl_fw;

CREATE USER pax_dml_api WITH LOGIN PASSWORD :'dml_api_pwd' NOSUPERUSER NOCREATEDB;
GRANT pax_dml TO pax_dml_api;

-- Flyway's tables belong to pax_ddl_fw, so these need pax_dml to read/write them
GRANT pax_dml TO pax_owner, pax_ddl;

-- ---------------------------------------------------------------------------
-- Database
-- ---------------------------------------------------------------------------
CREATE DATABASE pax OWNER pax_owner;

-- Flyway needs ability to create schemas
GRANT CONNECT, CREATE ON DATABASE pax TO pax_ddl;

-- API only connects
GRANT CONNECT ON DATABASE pax TO pax_dml;

EOSQL

###############################################################################
# 2. CONFIGURE FB DATABASE
###############################################################################

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "pax" <<'EOSQL'

-- ---------------------------------------------------------------------------
-- IMPORTANT: public schema must be usable by Flyway
-- ---------------------------------------------------------------------------
ALTER SCHEMA public OWNER TO pax_owner;

GRANT USAGE, CREATE ON SCHEMA public TO pax_ddl;
GRANT USAGE ON SCHEMA public TO pax_dml;

-- ---------------------------------------------------------------------------
-- Existing objects (if any exist at init time)
-- ---------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE
ON ALL TABLES IN SCHEMA public
TO pax_dml;

GRANT USAGE, SELECT
ON ALL SEQUENCES IN SCHEMA public
TO pax_dml;

-- ---------------------------------------------------------------------------
-- Default privileges (CRITICAL)
-- ---------------------------------------------------------------------------
-- Objects created by Flyway
ALTER DEFAULT PRIVILEGES FOR ROLE pax_ddl GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO pax_dml;
ALTER DEFAULT PRIVILEGES FOR ROLE pax_ddl GRANT USAGE, SELECT ON SEQUENCES TO pax_dml;

EOSQL

###############################################################################
# 3. KEYCLOAK DB
###############################################################################

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" \
	--set=kc_owner_pwd="$kc_owner_pwd" \
	<<'EOSQL'

CREATE USER kc_owner
WITH LOGIN PASSWORD :'kc_owner_pwd'
NOSUPERUSER NOCREATEDB;

CREATE DATABASE kc OWNER kc_owner;

GRANT CONNECT ON DATABASE kc TO kc_owner;

EOSQL
