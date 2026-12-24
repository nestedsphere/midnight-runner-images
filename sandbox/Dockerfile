FROM ghcr.io/jdx/mise:debian

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        chromium chromium-sandbox fonts-liberation gcc libc6-dev postgresql \
    && rm -rf /var/lib/apt/lists/*

RUN mise use --global \
    node@lts \
    go@latest \
    python@latest \
    ruby@latest \
    ripgrep@latest \
    jq@latest \
    yq@latest \
    helm@4

RUN mise skills sync --global

ENV MISE_SKILLS_AUTO_SYNC=false
