ARG PAX_KC_EG_VER
FROM quay.io/keycloak/keycloak:${PAX_KC_EG_VER}

COPY import/pax.json /opt/keycloak/data/import/pax.json
COPY secret-entry.sh /opt/keycloak/secret-entry.sh

ENV KC_DB=postgres
ENV KC_DB_URL=jdbc:postgresql://pgdb:5432/kc
ENV KC_DB_USERNAME=kc_owner
ENV KC_HOSTNAME_STRICT=false
ENV KC_HOSTNAME_STRICT_HTTPS=false
ENV KC_LOG_LEVEL=info
ENV KC_METRICS_ENABLED=true
ENV KC_HEALTH_ENABLED=true
ENV KEYCLOAK_ADMIN=admin
ENV KC_HTTP_ENABLED=true
ENV KC_PROXY_HEADERS=xforwarded

#KC < 23
ENV KC_PROXY=edge

ENTRYPOINT ["/bin/sh", "/opt/keycloak/secret-entry.sh"]
CMD ["start", "--import-realm"]
