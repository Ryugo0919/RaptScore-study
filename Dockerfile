FROM python:3.10-slim

ENV DEBIAN_FRONTEND=noninteractive
ENV PATH="/root/.local/bin:/root/.cargo/bin:${PATH}"

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
    bash \
    bedtools \
    build-essential \
    ca-certificates \
    cargo \
    curl \
    git \
    rustc \
 && rm -rf /var/lib/apt/lists/*

RUN curl -LsSf https://astral.sh/uv/install.sh | env UV_INSTALL_DIR=/usr/local/bin sh

WORKDIR /workspace/RaptScore

CMD ["bash"]
