# Use latest stable Ubuntu base from Microsoft
FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

# Avoid interactive prompts
ENV DEBIAN_FRONTEND=noninteractive

# Install essential packages for DFX, Rust, and Node.js tooling
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    libunwind-dev \
    pkg-config \
    libssl-dev \
    curl \
    wget \
    git \
    ca-certificates \
    apt-transport-https \
    && rm -rf /var/lib/apt/lists/*

# Install Node.js 20 LTS (required for mops)
RUN curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get install -y nodejs && \
    npm install -g npm@latest && \
    npm cache clean --force && \
    rm -rf /var/lib/apt/lists/*

# Install ic-mops globally as root (Motoko package manager)
RUN npm install -g ic-mops

# Switch to vscode user for installs
USER vscode
WORKDIR /home/vscode

# Create local directories
RUN mkdir -p /home/vscode/bin /home/vscode/.local/share/dfx/bin

# Install Rust (latest stable) with wasm32 target
RUN curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | \
    sh -s -- -y --default-toolchain stable && \
    bash -lc 'rustup target add wasm32-unknown-unknown'

# Add Rust to PATH
ENV PATH="/home/vscode/.cargo/bin:$PATH"

# Add DFX path and environment variables
ENV PATH="/home/vscode/bin:/home/vscode/.local/share/dfx/bin:/home/vscode/.cargo/bin:${PATH}"
ENV MO_DEV_HIDE_URLS=1
ENV RUST_BACKTRACE=1
ENV DFXVM_INIT_YES=true

# Verify major installs (Node, Rust)
RUN bash -lc 'node --version && npm --version && rustc --version && cargo --version && echo "✅ Base ICP Dev image ready."'
