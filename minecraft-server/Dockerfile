FROM eclipse-temurin:21-jre

RUN mkdir -p /opt/minecraft
RUN wget -O /opt/server.jar \
    https://piston-data.mojang.com/v1/objects/4707d00eb834b446575d89a61a11b5d548d8c001/server.jar

RUN mkdir -p /minecraft

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

RUN useradd -m minecraft \
    && chown -R minecraft:minecraft /minecraft /opt/server.jar /entrypoint.sh
USER minecraft

WORKDIR /minecraft
EXPOSE 25565

ENTRYPOINT ["/entrypoint.sh"]


