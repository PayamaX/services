ARG PAX_OS_EG_VER
ARG PAX_ND_VER
FROM node:${PAX_ND_VER} AS node-source
RUN npm install -g zxcvbn

FROM opensearchproject/opensearch:${PAX_OS_EG_VER}

USER root

# Copy Node.js and zxcvbn from official Node image instead of yum install
COPY --from=node-source /usr/local/bin/node /usr/local/bin/node
COPY --from=node-source /usr/local/lib/node_modules/zxcvbn /usr/local/lib/node_modules/zxcvbn
ENV NODE_PATH=/usr/local/lib/node_modules

COPY ./cfg/opensearch.yml /usr/share/opensearch/config/opensearch.yml
COPY ./cfg/opensearch-security/internal_users.yml /usr/share/opensearch/config/opensearch-security/internal_users.yml
COPY ./cfg/opensearch-security/roles.yml /usr/share/opensearch/config/opensearch-security/roles.yml
COPY ./cfg/opensearch-security/roles_mapping.yml /usr/share/opensearch/config/opensearch-security/roles_mapping.yml
COPY ./cfg/opensearch-security/config.yml /usr/share/opensearch/config/opensearch-security/config.yml

COPY ./.tls/root-ca.pem /usr/share/opensearch/config/root-ca.pem
COPY ./.tls/admin.pem /usr/share/opensearch/config/admin.pem
COPY ./.tls/admin-key.pem /usr/share/opensearch/config/admin-key.pem
COPY ./.tls/node1.pem /usr/share/opensearch/config/node1.pem
COPY ./.tls/node1-key.pem /usr/share/opensearch/config/node1-key.pem

RUN chown opensearch:opensearch /usr/share/opensearch/config/*.pem
RUN chmod 600 /usr/share/opensearch/config/*-key.pem
RUN chmod 644 /usr/share/opensearch/config/*.pem

COPY ./scripts/update-opensearch-password.sh /usr/local/bin/update-opensearch-password.sh
COPY ./scripts/secret-entry.sh /usr/local/bin/opensearch-secret-entry.sh
RUN chmod 755 /usr/local/bin/update-opensearch-password.sh /usr/local/bin/opensearch-secret-entry.sh \
	&& chown -R opensearch:opensearch /usr/share/opensearch/config/opensearch-security

ENV discovery.type=single-node
ENV bootstrap.memory_lock=true
ENV OPENSEARCH_JAVA_OPTS="-Xms512m -Xmx512m"
ENV DISABLE_INSTALL_DEMO_CONFIG=true
ENV DISABLE_SECURITY_PLUGIN=false

USER opensearch
ENTRYPOINT ["/usr/local/bin/opensearch-secret-entry.sh"]