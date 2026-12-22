FROM ghcr.io/jdx/mise:debian

RUN apt-get update \
    && apt-get install -y --no-install-recommends chromium chromium-sandbox fonts-liberation \
    && rm -rf /var/lib/apt/lists/*

RUN mise skills sync --global

ENV MISE_SKILLS_AUTO_SYNC=false
