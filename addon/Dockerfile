ARG GOVEE2MQTT_TAG=latest
FROM ghcr.io/bit-saver/govee2mqtt:${GOVEE2MQTT_TAG} AS govee2mqtt
# Keep in sync with ADDON_BASE in .github/workflows/build.yml
FROM ghcr.io/home-assistant/base-debian:bookworm
COPY run.sh /run.sh
COPY --from=govee2mqtt /app/govee /app/
COPY --from=govee2mqtt /app/assets /app/assets/
COPY --from=govee2mqtt /app/AmazonRootCA1.pem /app/
CMD [ "/run.sh" ]
LABEL \
    org.opencontainers.image.title="Home Assistant Add-on: Govee to MQTT Bridge" \
    org.opencontainers.image.description="Acts as a bridge between Govee devices and Home Assistant, via the Home Assistant MQTT Integration." \
    org.opencontainers.image.source="https://github.com/bit-saver/govee2mqtt" \
    org.opencontainers.image.licenses="MIT"
