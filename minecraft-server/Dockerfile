FROM eclipse-temurin:21-jre

# Build arguments passed by Docker Compose from .env.
# URL of the Minecraft server JAR to download during image build.
ARG MC_SERVER_JAVA_URL
ARG MC_CONTAINER_PORT=25565
ARG PUID=1001
ARG PGID=1001

# Default working directory for build and runtime commands.
WORKDIR /minecraft

# Copy startup script and mark it executable at copy time.
COPY --chmod=755 entrypoint.sh /entrypoint.sh

# In one layer: validate URL, normalize script line endings, download server jar,
# create a non-root user, and set ownership for runtime files.
RUN test -n "${MC_SERVER_JAVA_URL}" \
    && sed -i 's/\r$//' /entrypoint.sh \
    && wget -O /opt/server.jar "${MC_SERVER_JAVA_URL}" \
    && groupadd -g ${PGID} minecraft \
    && useradd -m -u ${PUID} -g ${PGID} minecraft\
    && chown -R minecraft:minecraft /minecraft /opt/server.jar /entrypoint.sh

USER minecraft

# Documents the Minecraft port the container listens on.
EXPOSE ${MC_CONTAINER_PORT}

# Start the server process through the entrypoint script.
ENTRYPOINT ["/entrypoint.sh"]


