ARG PAX_PG_MG_VER
FROM dpage/pgadmin4:${PAX_PG_MG_VER}

ARG PAX_PG_MG_EMAIL
ENV PGADMIN_DEFAULT_EMAIL=${PAX_PG_MG_EMAIL}
RUN test -n "${PGADMIN_DEFAULT_EMAIL}"

ENV PGADMIN_DEFAULT_PASSWORD_FILE=/run/secrets/pgadmin_password
ENV PGADMIN_SERVER_JSON_FILE=/var/lib/pgadmin/servers.json
ENV PGPASSFILE=/var/lib/pgadmin/.pgpass

COPY srv.json /var/lib/pgadmin/servers.json
COPY srv.sh /srv.sh

ENTRYPOINT ["/bin/sh", "/srv.sh"]
