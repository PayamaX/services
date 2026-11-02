ARG KC_EG_VER
FROM quay.io/keycloak/keycloak:${KC_EG_VER}

# Copy realms
COPY import/fb-realm.json /opt/keycloak/data/import/fb-realm.json

ARG PG_KC_OWNER_PWD
RUN test -n "${PG_KC_OWNER_PWD}" && echo "PG_KC_OWNER_PWD is `${PG_KC_OWNER_PWD}`"

ARG KC_ADMIN_PWD
RUN test -n "${KC_ADMIN_PWD}" && echo "KC_ADMIN_PWD is `${KC_ADMIN_PWD}`"

# Default configuration
ENV KC_DB=postgres
ENV KC_DB_URL=jdbc:postgresql://pgdb:5432/kc
ENV KC_DB_USERNAME=kc_owner
ENV KC_DB_PASSWORD=${PG_KC_OWNER_PWD}
#ENV KC_HOSTNAME=http://auth.farabank.local:19994
ENV KC_HOSTNAME_STRICT=false
ENV KC_HOSTNAME_STRICT_HTTPS=false
ENV KC_LOG_LEVEL=info
ENV KC_METRICS_ENABLED=true
ENV KC_HEALTH_ENABLED=true
ENV KEYCLOAK_ADMIN=admin
ENV KEYCLOAK_ADMIN_PASSWORD=${KC_ADMIN_PWD}
ENV KC_HTTP_ENABLED=true
ENV KC_PROXY_HEADERS=xforwarded

#KC < 23
ENV KC_PROXY=edge

ENTRYPOINT ["/opt/keycloak/bin/kc.sh"]
CMD ["start", "--import-realm"]