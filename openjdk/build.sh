#!/bin/bash

# 获取当前架构
ARCH="$(uname -m)"

# 根据架构设置标签和对应的 JDK 文件名
case "$ARCH" in
    "x86_64")
        ARCH_TAG="x86_64"
        JDK_FILE="OpenJDK8U-jdk_x64_linux_hotspot_8u442b06.tar.gz"
        ;;
    "aarch64")
        ARCH_TAG="aarch64"
        JDK_FILE="OpenJDK8U-jdk_aarch64_linux_hotspot_8u442b06.tar.gz"
        ;;
    *)
        echo "不支持的架构: $ARCH"
        exit 1
        ;;
esac

echo "构建架构: ${ARCH_TAG}"
echo "JDK 文件: ${JDK_FILE}"

# 传递两个构建参数：ARCH 和 JDK_FILE
docker build \
    --build-arg ARCH="${ARCH_TAG}" \
    --build-arg JDK_FILE="${JDK_FILE}" \
    -t "wangrui027/openjdk:8u442-${ARCH_TAG}" .

docker push "wangrui027/openjdk:8u442-${ARCH_TAG}"
