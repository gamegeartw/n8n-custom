FROM alpine:latest AS alpine
FROM n8nio/runners:2.6.3

# Copy apk and its deps from Alpine

COPY --from=alpine /sbin/apk /sbin/apk

COPY --from=alpine /usr/lib/libapk.so* /usr/lib/
USER root
RUN apk add --update --no-cache \
    font-noto-cjk \
    font-wqy-zenhei

RUN pip install --no-cache-dir \
    --target=/opt/runners/task-runner-python/.venv/lib/python3.13/site-packages \
    pandas numpy matplotlib

COPY n8n-task-runners.json /etc/n8n-task-runners.json
