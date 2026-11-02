#!/bin/bash
set -e

/usr/local/bin/docker-entrypoint.sh "$@" &

POSTGRES_PID=$!

echo "Waiting for PostgreSQL TCP..."

until pg_isready -h localhost -p 5432 -U "${POSTGRES_USER}"; do
    sleep 2
done

echo "Running Flyway migrations..."

/usr/local/bin/fw.sh

echo "Flyway completed."

wait $POSTGRES_PID
