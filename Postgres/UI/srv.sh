#!/bin/sh


# Create pgpass file in pgAdmin's storage directory
mkdir -p /var/lib/pgadmin
echo "pgdb:5432:*:pg:${PAX_PG_PG_PWD}" >> /var/lib/pgadmin/.pgpass
echo "pgdb:5432:*:pax_owner:${PAX_PG_PAX_OWNER_PWD}" >> /var/lib/pgadmin/.pgpass
echo "pgdb:5432:*:pax_ddl_fw:${PAX_PG_PAX_DDL_FW_PWD}" >> /var/lib/pgadmin/.pgpass
echo "pgdb:5432:*:pax_dml_api:${PAX_PG_PAX_DML_API_PWD}" >> /var/lib/pgadmin/.pgpass
echo "pgdb:5432:*:kc_owner:${PAX_PG_KC_OWNER_PWD}" >> /var/lib/pgadmin/.pgpass
chmod 600 /var/lib/pgadmin/.pgpass


/entrypoint.sh