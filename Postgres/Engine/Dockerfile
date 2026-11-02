ARG PAX_PG_FW_VER
ARG PAX_PG_EG_VER
ARG PAX_JAVA_VER
FROM flyway/flyway:${PAX_PG_FW_VER} AS flyway-source
FROM eclipse-temurin:${PAX_JAVA_VER} AS jre-source
FROM postgres:${PAX_PG_EG_VER}

ARG PAX_PG_PG_USR
ENV POSTGRES_USER=${PAX_PG_PG_USR}
RUN test -n "${POSTGRES_USER}" && echo "POSTGRES_USER is `${PG_PG_USR}`"

ARG PAX_PG_PG_PWD
ENV POSTGRES_PASSWORD=${PAX_PG_PG_PWD}
RUN test -n "${POSTGRES_PASSWORD}" && echo "POSTGRES_PASSWORD is `${PG_PG_PWD}`"

ARG PAX_PG_PG_DB
ENV POSTGRES_DB=${PAX_PG_PG_DB}
RUN test -n "${POSTGRES_DB}" && echo "POSTGRES_DB is `${PG_PG_DB}`"

ARG PAX_PG_PAX_OWNER_PWD
ENV POSTGRES_PAX_OWNER_PWD=${PAX_PG_PAX_OWNER_PWD}
RUN test -n "${POSTGRES_PAX_OWNER_PWD}" && echo "POSTGRES_PAX_OWNER_PWD is `${PG_PAX_OWNER_PWD}`"

ARG PAX_PG_PAX_DDL_FW_PWD
ENV PAX_PG_PAX_DDL_FW_PWD=${PAX_PG_PAX_DDL_FW_PWD}
RUN test -n "${PAX_PG_PAX_DDL_FW_PWD}" && echo "PAX_PG_PAX_DDL_FW_PWD is `${PAX_PG_PAX_DDL_FW_PWD}`"

ARG PAX_PG_PAX_DML_API_PWD
ENV PAX_PG_PAX_DML_API_PWD=${PAX_PG_PAX_DML_API_PWD}
RUN test -n "${PAX_PG_PAX_DML_API_PWD}" && echo "PAX_PG_PAX_DML_API_PWD is `${PAX_PG_PAX_DML_API_PWD}`"

ARG PAX_PG_KC_OWNER_PWD
ENV PAX_PG_KC_OWNER_PWD=${PAX_PG_KC_OWNER_PWD}
RUN test -n "${PAX_PG_KC_OWNER_PWD}" && echo "POSTGRES_KC_OWNER_PWD is `${PAX_PG_KC_OWNER_PWD}`"

# Copy JRE from eclipse-temurin
ENV JAVA_HOME=/opt/java/openjdk
COPY --from=jre-source $JAVA_HOME $JAVA_HOME
ENV PATH="${JAVA_HOME}/bin:${PATH}"

# Install gettext-base for envsubst
RUN apt-get update && apt-get install -y gettext-base && rm -rf /var/lib/apt/lists/*

# Copy Flyway from official image instead of downloading tarball
COPY --from=flyway-source /flyway /opt/flyway-${PAX_PG_FW_VER}

# Create symlink
RUN ln -sf /opt/flyway-${PAX_PG_FW_VER}/flyway /usr/local/bin/flyway

# Fix permissions
RUN chmod 755 /opt/flyway-${PAX_PG_FW_VER}/flyway

# Verify installation
RUN java -version
RUN /usr/local/bin/flyway -v

# Migrations
COPY migrations/ /migrations
RUN echo "Migration files:" && find /migrations -type f -print

# Initialization
COPY pg.sh /tmp/pg.sh
RUN envsubst '$PAX_PG_PAX_OWNER_PWD $PAX_PG_PAX_DDL_FW_PWD $PAX_PG_PAX_DML_API_PWD $PAX_PG_KC_OWNER_PWD' \
    < /tmp/pg.sh \
    > /docker-entrypoint-initdb.d/01-init.sh && \
    chmod 755 /docker-entrypoint-initdb.d/01-init.sh && \
    rm /tmp/pg.sh

# Flyway startup script (NOT initdb script)
COPY fw.sh /tmp/fw.sh
RUN envsubst '$PAX_PG_PAX_DDL_FW_PWD' \
    < /tmp/fw.sh \
    > /usr/local/bin/fw.sh && \
    chmod 755 /usr/local/bin/fw.sh && \
    rm /tmp/fw.sh

# Custom entrypoint
COPY ep.sh /usr/local/bin/ep.sh
RUN chmod 755 /usr/local/bin/ep.sh

ENTRYPOINT ["/usr/local/bin/ep.sh"]
CMD ["postgres"]