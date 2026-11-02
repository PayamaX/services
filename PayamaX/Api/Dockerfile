ARG PAX_AP_VER
ARG PAX_IMAGES_SUFFIX
FROM ghcr.io/payamax/api-${PAX_IMAGES_SUFFIX}:${PAX_AP_VER}


ARG PAX_PG_PAX_DML_API_PWD
RUN test -n "${PAX_PG_PAX_DML_API_PWD}" && echo "PAX_PG_PAX_DML_API_PWD is `${PAX_PG_PAX_DML_API_PWD}`"

ARG PAX_KC_PUB_REALM_URL
RUN test -n "${PAX_KC_PUB_REALM_URL}" && echo "PAX_KC_PUB_REALM_URL is `${PAX_KC_PUB_REALM_URL}`"

ARG PAX_FILES_PUB_URL
RUN test -n "${PAX_FILES_PUB_URL}" && echo "PAX_FILES_PUB_URL is `${PAX_FILES_PUB_URL}`"

ENV StorageConfig__AccessKey=FILE_S3_KEY
ENV StorageConfig__SecretKey=SECRET33

COPY ./.tls/root-ca.pem /usr/share/opensearch/config/root-ca.pem
COPY ./.tls/client.pem /usr/share/opensearch/config/client.pem
COPY ./.tls/client-key.pem /usr/share/opensearch/config/client-key.pem

USER root
RUN chown app:app /usr/share/opensearch/config/*.pem
RUN chmod 600 /usr/share/opensearch/config/*-key.pem
RUN chmod 644 /usr/share/opensearch/config/*.pem
USER app