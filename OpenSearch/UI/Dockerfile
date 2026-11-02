ARG PAX_OS_UI_VER
FROM opensearchproject/opensearch-dashboards:${PAX_OS_UI_VER}

ARG PAX_OS_EG_PWD
ENV PAX_OS_EG_PWD=${PAX_OS_EG_PWD}
RUN test -n "${PAX_OS_EG_PWD}" && echo "PAX_OS_EG_PWD is `${PAX_OS_EG_PWD}`"

ARG PAX_OS_EG_URL
ENV OPENSEARCH_HOSTS=${PAX_OS_EG_URL}
RUN test -n "${PAX_OS_EG_URL}" && echo "PAX_OS_EG_URL is `${PAX_OS_EG_URL}`"

COPY ./cfg/opensearch_dashboards.yml /usr/share/opensearch-dashboards/config/opensearch_dashboards.yml
COPY ./.tls/root-ca.pem /usr/share/opensearch-dashboards/config/root-ca.pem
COPY ./.tls/admin.pem /usr/share/opensearch-dashboards/config/admin.pem
COPY ./.tls/admin-key.pem /usr/share/opensearch-dashboards/config/admin-key.pem

# Default configuration
ENV DISABLE_SECURITY_DASHBOARDS_PLUGIN=false