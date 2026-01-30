#!/bin/bash

# 获取当前架构
ARCH="$(uname -m)"

# 根据架构设置标签
case "$ARCH" in
    "x86_64")
        ARCH_TAG="x86_64"
        ;;
    "aarch64")
        ARCH_TAG="aarch64"
        ;;
    *)
        echo "不支持的架构: $ARCH"
        exit 1
        ;;
esac

echo "构建架构: ${ARCH_TAG}"

TOMCAT_VERSION=9.0.102

# 传递构建参数：ARCH
docker build \
    --build-arg ARCH="${ARCH_TAG}" \
	--build-arg TOMCAT_VERSION="${TOMCAT_VERSION}" \
    -t "wangrui027/tomcat:${TOMCAT_VERSION}-${ARCH_TAG}" .

docker push "wangrui027/tomcat:${TOMCAT_VERSION}-${ARCH_TAG}"
