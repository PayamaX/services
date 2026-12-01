ARG PAX_PG_EG_VER
FROM postgres:${PAX_PG_EG_VER}

ARG PAX_PG_PG_USR
ENV POSTGRES_USER=${PAX_PG_PG_USR}
RUN test -n "${POSTGRES_USER}"

ARG PAX_PG_PG_DB
ENV POSTGRES_DB=${PAX_PG_PG_DB}
RUN test -n "${POSTGRES_DB}"

COPY pg.sh /docker-entrypoint-initdb.d/01-init.sh
RUN chmod 755 /docker-entrypoint-initdb.d/01-init.sh
