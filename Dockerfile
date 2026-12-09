FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
ENV OSS_CAD_DATE=2026-12-06
ENV OSS_CAD_TAG=20261206

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    ca-certificates \
    curl \
    git \
    make \
    python3 \
    python3-pip \
    python3-venv \
    && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL "https://github.com/YosysHQ/oss-cad-suite-build/releases/download/${OSS_CAD_DATE}/oss-cad-suite-linux-x64-${OSS_CAD_TAG}.tgz" \
    | tar -xz -C /opt

ENV PATH="/opt/oss-cad-suite/bin:${PATH}"

RUN python3 -m venv /opt/venv
ENV PATH="/opt/venv/bin:${PATH}"

RUN pip install --no-cache-dir \
    cocotb==2.0.0 \
    pytest==8.3.5

WORKDIR /workspace

RUN apt-get update && apt-get install -y --no-install-recommends python3-dev \
    && rm -rf /var/lib/apt/lists/*
