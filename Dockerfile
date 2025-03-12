FROM quay.io/keycloak/keycloak:latest AS builder

# Enable health and metrics support
ENV KC_HEALTH_ENABLED=true
ENV KC_METRICS_ENABLED=true

WORKDIR /opt/keycloak

FROM quay.io/keycloak/keycloak:latest
COPY --from=builder /opt/keycloak/ /opt/keycloak/

COPY rootCA.cer /tmp/rootCA.cer

USER root
RUN mkdir -p /etc/ssl/certs/java
RUN keytool -import -trustcacerts -keystore /etc/ssl/certs/java/cacerts -storepass changeit -alias myldap -file /tmp/rootCA.cer -noprompt



