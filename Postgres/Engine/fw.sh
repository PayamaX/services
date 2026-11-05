#!/bin/bash
set -e

echo "Running Flyway migrations..."

flyway \
    -X \
    -url="jdbc:postgresql://localhost:5432/pax" \
    -user="pax_ddl_fw" \
    -password="${PAX_PG_PAX_DDL_FW_PWD}" \
    -locations="filesystem:/migrations" \
    migrate

echo "Flyway completed."
