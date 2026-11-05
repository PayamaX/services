#!/bin/bash
set -e

###############################################################################
# 1. CREATE ROLES + DATABASES
###############################################################################

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<-EOSQL

-- ---------------------------------------------------------------------------
-- Roles
-- ---------------------------------------------------------------------------
CREATE ROLE pax_ddl NOLOGIN;
CREATE ROLE pax_dml NOLOGIN;

CREATE USER pax_owner WITH LOGIN PASSWORD '$PAX_PG_PAX_OWNER_PWD' NOSUPERUSER NOCREATEDB;

CREATE USER pax_ddl_fw WITH LOGIN PASSWORD '$PAX_PG_PAX_DDL_FW_PWD' NOSUPERUSER NOCREATEDB;
GRANT pax_ddl TO pax_ddl_fw;

CREATE USER pax_dml_api WITH LOGIN PASSWORD '$PAX_PG_PAX_DML_API_PWD' NOSUPERUSER NOCREATEDB;
GRANT pax_dml TO pax_dml_api;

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

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "pax" <<-EOSQL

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

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname "$POSTGRES_DB" <<-EOSQL

CREATE USER kc_owner
WITH LOGIN PASSWORD '$PAX_PG_KC_OWNER_PWD'
NOSUPERUSER NOCREATEDB;

CREATE DATABASE kc OWNER kc_owner;

GRANT CONNECT ON DATABASE kc TO kc_owner;

EOSQL