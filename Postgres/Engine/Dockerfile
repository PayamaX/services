ARG PAX_PG_FW_VER
ARG PAX_PG_EG_VER
ARG PAX_JRE_VER
FROM flyway/flyway:${PAX_PG_FW_VER} AS flyway-source
FROM eclipse-temurin:${PAX_JRE_VER} AS jre-source
FROM postgres:${PAX_PG_EG_VER}

ARG PAX_PG_PG_USR
ENV POSTGRES_USER=${PAX_PG_PG_USR}
RUN test -n "${POSTGRES_USER}" && echo "POSTGRES_USER is `${PG_PG_USR}`"

ARG PAX_PG_PG_DB
ENV POSTGRES_DB=${PAX_PG_PG_DB}
RUN test -n "${POSTGRES_DB}" && echo "POSTGRES_DB is `${PG_PG_DB}`"

# Copy JRE from eclipse-temurin
ENV JAVA_HOME=/opt/java/openjdk
COPY --from=jre-source $JAVA_HOME $JAVA_HOME
ENV PATH="${JAVA_HOME}/bin:${PATH}"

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

# Initialization reads /run/secrets at container start.
COPY pg.sh /docker-entrypoint-initdb.d/01-init.sh
COPY fw.sh /usr/local/bin/fw.sh
COPY ep.sh /usr/local/bin/ep.sh
RUN chmod 755 /docker-entrypoint-initdb.d/01-init.sh /usr/local/bin/fw.sh /usr/local/bin/ep.sh

ENTRYPOINT ["/usr/local/bin/ep.sh"]
CMD ["postgres"]