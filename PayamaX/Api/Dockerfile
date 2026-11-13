ARG PAX_AP_VER
ARG PAX_IMAGES_SUFFIX
FROM ghcr.io/payamax/api-${PAX_IMAGES_SUFFIX}:${PAX_AP_VER}


ARG PAX_PG_PAX_DML_API_PWD
RUN test -n "${PAX_PG_PAX_DML_API_PWD}" && echo "PAX_PG_PAX_DML_API_PWD is `${PAX_PG_PAX_DML_API_PWD}`"

ARG PAX_PG_PAX_DDL_FW_PWD
RUN test -n "${PAX_PG_PAX_DDL_FW_PWD}"
ENV SPRING_FLYWAY_USER=pax_ddl_fw
ENV SPRING_FLYWAY_PASSWORD=${PAX_PG_PAX_DDL_FW_PWD}
ENV SPRING_PROFILES_ACTIVE=production

ARG PAX_FILES_PUB_URL
RUN test -n "${PAX_FILES_PUB_URL}" && echo "PAX_FILES_PUB_URL is `${PAX_FILES_PUB_URL}`"

ARG PAX_AUTH_REALM_URL
RUN test -n "${PAX_AUTH_REALM_URL}" && echo "PAX_AUTH_REALM_URL is `${PAX_AUTH_REALM_URL}`"

ARG PAX_ADMIN_URL
RUN test -n "${PAX_ADMIN_URL}" && echo "PAX_ADMIN_URL is `${PAX_ADMIN_URL}`"

ENV StorageConfig__AccessKey=FILE_S3_KEY
ENV StorageConfig__SecretKey=SECRET33
ENV OAUTH2_PUBLIC_REALM_URL=${PAX_AUTH_REALM_URL}
ENV OAUTH2_PRIVATE_REALM_URL="http://kc:8080/realms/pax"
ENV OAUTH2_HEALTH_URL="http://kc:8080/health/ready"
ENV OAUTH2_CLIENT_ID="SwaggerUI"
ENV OAUTH2_ISSUERS_0=${PAX_AUTH_REALM_URL}
ENV PAX_ADMIN_URL=${PAX_ADMIN_URL}
ENV PAX_ADMIN_URL=${PAX_ADMIN_URL}

ENV SWAGGER_ACCESS_ALLOWED_IP_RANGES_0=0.0.0.0/0
ENV CORS_ALLOWED_ORIGINS_0=${PAX_ADMIN_URL}
ENV CORS_ALLOWED_ORIGINS_1=http://localhost:5173

ENV SPRING_R2DBC_URL=r2dbc:postgresql://pgdb:5432/pax
ENV SPRING_DATASOURCE_URL=jdbc:postgresql://pgdb:5432/pax
ENV SPRING_FLYWAY_URL=jdbc:postgresql://pgdb:5432/pax

COPY ./.tls/root-ca.pem /usr/share/opensearch/config/root-ca.pem
COPY ./.tls/client.pem /usr/share/opensearch/config/client.pem
COPY ./.tls/client-key.pem /usr/share/opensearch/config/client-key.pem

USER root
RUN chown app:app /usr/share/opensearch/config/*.pem
RUN chmod 600 /usr/share/opensearch/config/*-key.pem
RUN chmod 644 /usr/share/opensearch/config/*.pem
USER app