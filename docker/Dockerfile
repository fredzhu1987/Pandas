# ==============================================================================
# Pandas RO Server (Simplified Chinese) - Multi-Stage Minimal Dockerfile
# Build from repository root:
#   docker build -f docker/Dockerfile -t ghcr.io/fredzhu1987/pandas-ro:v1.2.5-zh .
# ==============================================================================

FROM ubuntu:22.04 AS builder

ARG PACKETVER=20211117
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
        build-essential \
        cmake \
        git \
        libmysqlclient-dev \
        libpcre3-dev \
        zlib1g-dev \
        libnsl-dev \
        ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /src
COPY . /src/

RUN mkdir -p conf/import db/import conf/msg_conf/import src/custom \
    && cp -an conf/import-tmpl/. conf/import/ \
    && cp -an db/import-tmpl/. db/import/ \
    && cp -an conf/msg_conf/import-tmpl/. conf/msg_conf/import/ \
    && printf '#ifndef CONFIG_CUSTOM_DEFINES_PRE_HPP\n#define CONFIG_CUSTOM_DEFINES_PRE_HPP\n#define PACKETVER %s\n#define PACKETVER_RE\n#endif\n' "${PACKETVER}" > src/custom/defines_pre.hpp \
    && mkdir -p cbuild && cd cbuild \
    && cmake -G "Unix Makefiles" .. -DCMAKE_BUILD_TYPE=Release -DENABLE_PRERE_MODE=OFF \
    && make -j"$(nproc)" login-server char-server map-server web-server mapcache \
    && cd /src \
    && strip --strip-unneeded login-server char-server map-server web-server mapcache

# ------------------------------------------------------------------------------
# Minimal Runtime Stage (~70 MB compressed)
# ------------------------------------------------------------------------------
FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

LABEL org.opencontainers.image.title="Pandas RO Server (Simplified Chinese)" \
      org.opencontainers.image.description="Pre-compiled Pandas RO (rAthena) Renewal server with Simplified Chinese NPC/Mob localization and /data external mapping" \
      org.opencontainers.image.source="https://github.com/fredzhu1987/Pandas" \
      org.opencontainers.image.licenses="GPL-3.0"

RUN apt-get update && apt-get install -y --no-install-recommends \
        libmysqlclient21 \
        libpcre3 \
        zlib1g \
        libnsl2 \
        libstdc++6 \
        ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /opt/pandas

COPY --from=builder /src/login-server /src/char-server /src/map-server /src/web-server /src/mapcache /opt/pandas/
COPY --from=builder /src/conf /opt/pandas/conf
COPY --from=builder /src/db /opt/pandas/db
COPY --from=builder /src/npc /opt/pandas/npc
COPY --from=builder /src/sql-files /opt/pandas/sql-files
COPY --from=builder /src/LICENSE /opt/pandas/LICENSE
COPY docker/entrypoint.sh /entrypoint.sh

RUN mkdir -p /opt/pandas-defaults/conf /opt/pandas-defaults/db /opt/pandas-defaults/npc \
    && cp -a /opt/pandas/conf/import /opt/pandas-defaults/conf/import \
    && cp -a /opt/pandas/db/import /opt/pandas-defaults/db/import \
    && cp -a /opt/pandas/npc/custom /opt/pandas-defaults/npc/custom \
    && cp -a /opt/pandas/npc/scripts_custom.conf /opt/pandas-defaults/npc/scripts_custom.conf \
    && chmod +x /entrypoint.sh /opt/pandas/login-server /opt/pandas/char-server /opt/pandas/map-server /opt/pandas/web-server /opt/pandas/mapcache

VOLUME ["/data"]
EXPOSE 6900 6121 5121

ENTRYPOINT ["/entrypoint.sh"]
