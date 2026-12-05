FROM alpine:3.21
RUN apk add --no-cache ca-certificates curl unzip
WORKDIR /app
ARG XRAY_VERSION=26.11.9
RUN curl -L -o /tmp/xray.zip https://github.com/XTLS/Xray-core/releases/download/v${XRAY_VERSION}/Xray-linux-64.zip \
 && unzip -o /tmp/xray.zip -d /app \
 && rm -f /tmp/xray.zip \
 && chmod +x /app/xray
COPY config.json.template entrypoint.sh /app/
RUN chmod +x /app/entrypoint.sh
EXPOSE 8080
ENTRYPOINT ["/app/entrypoint.sh"]
