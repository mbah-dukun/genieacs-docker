FROM node:20-bookworm

RUN apt-get update && apt-get install -y \
    git \
    bash \
    supervisor \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN git clone https://github.com/genieacs/genieacs.git . \
    && rm -rf node_modules package-lock.json \
    && npm install \
    && npm rebuild \
    && npm run build

RUN mkdir -p /data /config /ext /logs

# Copy supervisor config
COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf

EXPOSE 7547 7557 7567 3000

ENV GENIEACS_EXT_DIR=/ext \
    GENIEACS_CWMP_ACCESS_LOG_FILE=/logs/cwmp.log \
    GENIEACS_NBI_ACCESS_LOG_FILE=/logs/nbi.log \
    GENIEACS_FS_ACCESS_LOG_FILE=/logs/fs.log \
    GENIEACS_UI_ACCESS_LOG_FILE=/logs/ui.log \
    GENIEACS_DEBUG_FILE=/logs/debug.log

CMD ["/usr/bin/supervisord", "-n"]