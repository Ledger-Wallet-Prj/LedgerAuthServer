FROM quay.io/keycloak/keycloak:26.6.3 AS builder

ENV KC_DB=postgres
ENV KC_HEALTH_ENABLED=true
ENV KC_METRICS_ENABLED=true

WORKDIR /opt/keycloak

# Copy custom providers and themes
COPY providers/ /opt/keycloak/providers/
COPY themes/ /opt/keycloak/themes/

RUN /opt/keycloak/bin/kc.sh build

FROM quay.io/keycloak/keycloak:26.6.3

COPY --from=builder /opt/keycloak/ /opt/keycloak/

COPY --chown=keycloak:keycloak certs/localhost.pem /opt/keycloak/conf/server.crt.pem
COPY --chown=keycloak:keycloak certs/localhost-key.pem /opt/keycloak/conf/server.key.pem

ENTRYPOINT ["/opt/keycloak/bin/kc.sh"]
CMD ["start", "--optimized"]
