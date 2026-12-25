ARG PAX_KC_EG_VER
FROM quay.io/keycloak/keycloak:${PAX_KC_EG_VER}

COPY import/pax.json /opt/keycloak/data/import/pax.json
COPY secret-entry.sh /opt/keycloak/secret-entry.sh

ENV KC_DB=postgres
ENV KC_DB_URL=jdbc:postgresql://pgdb:5432/kc
ENV KC_DB_USERNAME=kc_owner
ENV KC_HOSTNAME_STRICT=false
ENV KC_LOG_LEVEL=info
ENV KC_METRICS_ENABLED=true
ENV KC_HEALTH_ENABLED=true
# Keep /health on 8080. Since Keycloak 25 it moves to management port 9000 by default.
ENV KC_HTTP_MANAGEMENT_HEALTH_ENABLED=false
ENV KC_BOOTSTRAP_ADMIN_USERNAME=admin
ENV KC_HTTP_ENABLED=true
ENV KC_PROXY_HEADERS=xforwarded


ENTRYPOINT ["/bin/sh", "/opt/keycloak/secret-entry.sh"]
CMD ["start", "--import-realm"]
