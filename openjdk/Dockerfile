##################### 镜像更新时需要修改的部分 #####################
ARG ARCH

FROM wangrui027/almalinux:8-${ARCH}

ARG ARCH

LABEL image.name=wangrui027/openjdk
LABEL image.tag=8u442-${ARCH}

ARG JDK_FILE
ADD ${JDK_FILE} /usr/java

##################### 镜像更新时需要修改的部分 #####################

ENV JAVA_HOME /usr/java/latest
ENV CLASSPATH .:${JAVA_HOME}/lib/tools.jar:${JAVA_HOME}/jre/lib/dt.jar
ENV PATH ${JAVA_HOME}/bin:${PATH}

RUN ln -sf /usr/java/jdk* /usr/java/latest
