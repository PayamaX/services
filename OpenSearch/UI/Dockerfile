ARG OS_UI_VER
FROM opensearchproject/opensearch-dashboards:${OS_UI_VER}

ARG OS_EG_PWD
ENV OS_EG_PWD=${OS_EG_PWD}
RUN test -n "${OS_EG_PWD}" && echo "OS_EG_PWD is `${OS_EG_PWD}`"

ARG OS_EG_URL
ENV OPENSEARCH_HOSTS=${OS_EG_URL}
RUN test -n "${OS_EG_URL}" && echo "OS_EG_URL is `${OS_EG_URL}`"

COPY ./cfg/opensearch_dashboards.yml /usr/share/opensearch-dashboards/config/opensearch_dashboards.yml
COPY ./.tls/root-ca.pem /usr/share/opensearch-dashboards/config/root-ca.pem
COPY ./.tls/admin.pem /usr/share/opensearch-dashboards/config/admin.pem
COPY ./.tls/admin-key.pem /usr/share/opensearch-dashboards/config/admin-key.pem

# Default configuration
ENV DISABLE_SECURITY_DASHBOARDS_PLUGIN=false