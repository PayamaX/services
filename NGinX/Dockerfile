FROM certbot/dns-cloudflare:v5.10.0 AS certbot

FROM nginx:alpine

# Certbot and the Cloudflare DNS plugin, copied from the official image.
COPY --from=certbot /usr/local /usr/local
COPY --from=certbot /opt/certbot /opt/certbot

RUN apk add --no-cache openssl ca-certificates

ARG PAX_NGINX_SSL=false
ENV PAX_NGINX_SSL=${PAX_NGINX_SSL}

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY nginx.ssl.conf /tmp/nginx.ssl.conf
COPY entrypoint.sh /pax-entrypoint.sh
COPY .cf/token /etc/cloudflare.token
RUN sed -i 's/\r$//' /pax-entrypoint.sh \
    && chmod 755 /pax-entrypoint.sh \
    && chmod 600 /etc/cloudflare.token \
    && if [ "$PAX_NGINX_SSL" = "true" ]; then cat /tmp/nginx.ssl.conf >> /etc/nginx/conf.d/default.conf; fi \
    && rm -f /tmp/nginx.ssl.conf

VOLUME ["/etc/letsencrypt", "/var/lib/letsencrypt"]
EXPOSE 443

ENTRYPOINT ["/pax-entrypoint.sh"]
CMD ["nginx", "-g", "daemon off;"]
