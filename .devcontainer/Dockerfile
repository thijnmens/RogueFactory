# Dev container for Rogue Factory: headless Godot plus command-line tooling.
# The Godot editor itself runs on your own machine; keep both on the same version.
FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

ARG GODOT_VERSION=4.8
# Export templates are ~1 GB, so they are off by default. Build with
# INSTALL_EXPORT_TEMPLATES=true when you need to export builds from the container.
ARG INSTALL_EXPORT_TEMPLATES=false

RUN apt-get update \
 && apt-get install -y --no-install-recommends unzip wget ca-certificates python3-pip libfontconfig1 \
      nodejs npm git \
 && rm -rf /var/lib/apt/lists/*

RUN wget -q "https://github.com/godotengine/godot/releases/download/${GODOT_VERSION}-stable/Godot_v${GODOT_VERSION}-stable_linux.x86_64.zip" -O /tmp/godot.zip \
 && unzip -q /tmp/godot.zip -d /tmp/godot \
 && mv /tmp/godot/Godot_v${GODOT_VERSION}-stable_linux.x86_64 /usr/local/bin/godot \
 && rm -rf /tmp/godot /tmp/godot.zip

USER vscode

RUN if [ "${INSTALL_EXPORT_TEMPLATES}" = "true" ]; then \
      dir="$HOME/.local/share/godot/export_templates/${GODOT_VERSION}.stable" \
      && mkdir -p "$dir" \
      && wget -q "https://github.com/godotengine/godot/releases/download/${GODOT_VERSION}-stable/Godot_v${GODOT_VERSION}-stable_export_templates.tpz" -O /tmp/templates.tpz \
      && unzip -q -j /tmp/templates.tpz -d "$dir" \
      && rm /tmp/templates.tpz; \
    fi

RUN pip install --user --break-system-packages --no-cache-dir "gdtoolkit==4.*"
ENV PATH="/home/vscode/.local/bin:${PATH}"

# Claude Code CLI, installed for the vscode user so `claude update` works without root.
# Its settings and login live in ~/.claude, which devcontainer.json keeps in a volume.
ENV CLAUDE_CONFIG_DIR=/home/vscode/.claude
RUN npm config set prefix "$HOME/.local" \
 && npm install -g @anthropic-ai/claude-code \
 && npm cache clean --force \
 && mkdir -p "$CLAUDE_CONFIG_DIR"
