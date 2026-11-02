ARG PAX_AP_VER
ARG PAX_IMAGES_SUFFIX
FROM ghcr.io/payamax/api-${PAX_IMAGES_SUFFIX}:${PAX_AP_VER}


ARG PG_PAX_DML_API_PWD
RUN test -n "${PG_PAX_DML_API_PWD}" && echo "PG_PAX_DML_API_PWD is `${PG_PAX_DML_API_PWD}`"

ARG KC_PUB_REALM_URL
RUN test -n "${KC_PUB_REALM_URL}" && echo "KC_PUB_REALM_URL is `${KC_PUB_REALM_URL}`"

ARG PAX_FILES_PUB_URL
RUN test -n "${PAX_FILES_PUB_URL}" && echo "PAX_FILES_PUB_URL is `${PAX_FILES_PUB_URL}`"

ENV ASPNETCORE_ENVIRONMENT=DockerDevelopment
ENV CorsConfig__Origins__0=http://localhost:5173
ENV CorsConfig__Origins__1=http://localhost:8080
ENV CorsConfig__Origins__2=https://winad.payamax.app
ENV CorsConfig__Origins__3=https://macad.payamax.app
ENV CorsConfig__Origins__4=https://winkmp.payamax.app
ENV CorsConfig__Origins__5=https://mackmp.payamax.app
ENV CorsConfig__Methods__0=*
ENV CorsConfig__Headers__0=*
ENV NHibernateExtendedConfig__ConnectionString=Server=pgdb;Port=5432;Database=pax;uid=fb_dml_api;pwd=${PG_PAX_DML_API_PWD}
ENV NHibernateExtendedConfig__MappingsExportFolder=
ENV NHibernateExtendedConfig__LogFormattedSql=true
ENV NHibernateExtendedConfig__LogSqlInConsole=true
ENV OAuth2Config__PrivateRealmUrl=http://kckc:8080/realms/pax
ENV OAuth2Config__HealthUrl=http://kckc:8080/health/ready
ENV OAuth2Config__PublicRealmUrl=${KC_PUB_REALM_URL}
ENV OAuth2Config__Issuers__0=${KC_PUB_REALM_URL}
ENV OpenSearchConfig__HealthUrl=https://oseg:9200/_cluster/health
ENV Serilog__WriteTo__1__Name=OpenSearch
ENV Serilog__WriteTo__1__Args__nodeUris=https://oseg:9200
ENV Serilog__WriteTo__1__Args__indexFormat=pax-api-logs-{0:yyyy.MM.dd}
ENV Serilog__WriteTo__1__Args__emitEventFailure=WriteToSelfLog
ENV Serilog__WriteTo__1__Args__autoRegisterTemplate=true
ENV Serilog__WriteTo__1__Args__connection="No1.OpenSearchCommons.OpenSearchClientCertificateHttpConnection, No1.OpenSearchCommons"
ENV StorageConfig__ServiceUrl=http://pax-sw-s3:8333
ENV StorageConfig__publicUrl=${PAX_FILES_PUB_URL}
ENV StorageConfig__DownloadUrlTimeout=00:05:00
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