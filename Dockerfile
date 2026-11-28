# Dufs on Railway: the official 2 MB binary behind a shell, so the start
# command can expand credentials and PORT from service variables.
FROM alpine:3.22

COPY --from=sigoden/dufs:v0.47.0 /bin/dufs /usr/local/bin/dufs
RUN chmod +x /usr/local/bin/dufs

WORKDIR /data

CMD ["dufs", "/data"]
