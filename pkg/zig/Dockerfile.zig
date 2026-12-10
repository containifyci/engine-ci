FROM alpine:3.25
ARG ZIG_VERSION=0.17.1

RUN apk add --no-cache python3 nodejs && \
    apk add --no-cache --virtual .build-deps curl xz && \
    ZIG_ARCH=$(uname -m | sed 's/arm64/aarch64/' | sed 's/amd64/x86_64/') && \
    curl -L https://ziglang.org/download/${ZIG_VERSION}/zig-${ZIG_ARCH}-linux-${ZIG_VERSION}.tar.xz \
    | tar -xJ -C /usr/local && \
    ln -s /usr/local/zig-${ZIG_ARCH}-linux-${ZIG_VERSION}/zig /usr/local/bin/zig && \
    apk del .build-deps

WORKDIR /app

# Verify Zig installation
RUN zig version