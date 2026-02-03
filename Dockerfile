FROM alpine:latest AS alpine
FROM n8nio/n8n:latest
USER root

# Copy apk and its deps from Alpine

COPY --from=alpine /sbin/apk /sbin/apk

COPY --from=alpine /usr/lib/libapk.so* /usr/lib/

# 安裝 Python 及其相關編譯套件
RUN apk add --update --no-cache python3 py3-pip make g++
RUN apk add --no-cache libaio wget unzip libnsl

## 2. 建立 Oracle 目錄並複製本地驅動程式
WORKDIR /opt/oracle

#複製ORACLE驅動程式到docker中
COPY instantclient-sdk-linux.x64-19.30.0.0.0dbru.zip .
COPY instantclient-basic-linux.x64-19.30.0.0.0dbru.zip .
#執行解壓縮
RUN unzip instantclient-basic-linux.x64-19.30.0.0.0dbru.zip -d /opt/oracle/ 
RUN rm -rf /opt/oracle/META-INF
RUN unzip instantclient-sdk-linux.x64-19.30.0.0.0dbru.zip -d /opt/oracle/

RUN chown -R node:node /opt/oracle

# 链接libclntsh.so
#RUN ln -s /opt/oracle/instantclient_19_30/libclntsh.so.11.1 /opt/oracle/instantclient/libclntsh.so
# 链接libnsl.so.1
#RUN ln -s /usr/lib/libnsl.so.3 /usr/lib/libnsl.so.1

ENV LD_LIBRARY_PATH="/opt/oracle/instantclient_19_30"
ENV PATH="$PATH:/opt/oracle/instantclient_19_30"
# 允許在系統環境安裝 Python 套件
ENV PIP_BREAK_SYSTEM_PACKAGES=1
USER node
