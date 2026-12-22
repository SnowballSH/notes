FROM docker.io/oven/bun:1.5.0@sha256:01967713f1169462f5d7a800801b3371a1061262bb44b9425a9049cee5d8eed8 AS site
COPY --from=ghcr.io/typst/typst:0.15.1@sha256:032e292249bcd378480cc7c142cfa324b63ef8aadeb88d7e7230320c4c9c422f /bin/typst /usr/local/bin/typst
WORKDIR /src
RUN chown bun:bun /src
USER bun
COPY --chown=bun:bun package.json bun.lock bunfig.toml ./
RUN bun install --frozen-lockfile
COPY --chown=bun:bun . .
RUN bun run check
RUN bun run lint
RUN bun run test
RUN bun run build

FROM docker.io/library/caddy:2.11.7@sha256:36c24ad91a7ff7bc4c87fe22bfa8df3c4b18da0773d73fc12ee2c52b98c0bb7e
ARG SOURCE_COMMIT=unknown
LABEL org.opencontainers.image.source="https://github.com/SnowballSH/notes" \
      org.opencontainers.image.revision="${SOURCE_COMMIT}" \
      org.opencontainers.image.version="${SOURCE_COMMIT}" \
      org.opencontainers.image.title="notes" \
      org.opencontainers.image.description="Academic lecture notes" \
      org.opencontainers.image.url="https://notes.snowballsh.com" \
      org.opencontainers.image.vendor="SnowballSH"
RUN apk add --no-cache libcap \
 && setcap -r /usr/bin/caddy \
 && apk del libcap \
 && addgroup -S -g 10001 notes \
 && adduser -S -D -H -u 10001 -G notes -h /nonexistent -s /sbin/nologin notes
COPY Caddyfile.container /etc/caddy/Caddyfile
COPY --from=site /src/build /srv
USER 10001:10001
EXPOSE 8080
