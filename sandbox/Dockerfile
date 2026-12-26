FROM ghcr.io/jdx/mise:debian

# Playwright downloads Chromium at runtime. Install its Debian libraries here.
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        gcc libc6-dev postgresql \
        fonts-liberation libasound2t64 libatk-bridge2.0-0t64 libatk1.0-0t64 \
        libatspi2.0-0t64 libcairo2 libcups2t64 libdbus-1-3 libdrm2 \
        libfontconfig1 libfreetype6 libgbm1 libglib2.0-0t64 libnspr4 libnss3 \
        libpango-1.0-0 libx11-6 libxcb1 libxcomposite1 libxdamage1 libxext6 \
        libxfixes3 libxkbcommon0 libxrandr2 \
    && rm -rf /var/lib/apt/lists/*

RUN useradd --create-home --user-group --shell /bin/bash sandbox \
    && mkdir -p /mise \
    && chown -R sandbox:sandbox /mise

ENV HOME=/home/sandbox
USER sandbox

RUN mise use --global \
    node@lts \
    go@latest \
    python@latest \
    ruby@latest \
    ripgrep@latest \
    jq@latest \
    yq@latest \
    helm@4 \
    github-cli@latest \
    gh-stack@prefix:0.3

RUN mkdir -p "$HOME/.local/lib/gh-stack" \
    && ln -s "$(mise which gh-stack)" "$HOME/.local/lib/gh-stack/gh-stack" \
    && cd "$HOME/.local/lib/gh-stack" \
    && gh extension install .

RUN mise skills sync --global

ENV MISE_SKILLS_AUTO_SYNC=false

RUN gh --version && gh stack --version
