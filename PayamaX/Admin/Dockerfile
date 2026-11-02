ARG FB_AD_VER
ARG FB_IMAGES_SUFFIX
FROM ghcr.io/payamax/admin-${FB_IMAGES_SUFFIX}:${FB_AD_VER}

ARG KC_URL
RUN test -n "${KC_URL}" && echo "KC_URL is `${KC_URL}`"

ARG KC_REALM
RUN test -n "${KC_REALM}" && echo "KC_REALM is `${KC_REALM}`"

ARG FB_API_URL
RUN test -n "${FB_API_URL}" && echo "FB_API_URL is `${FB_API_URL}`"

ENV KC_URL=${KC_URL}
ENV KC_REALM=${KC_REALM}
ENV API_BASE=${FB_API_URL}

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]