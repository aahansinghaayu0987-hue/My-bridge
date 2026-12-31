FROM alpine:latest

RUN apk add --no-cache curl gzip caddy

RUN curl -L https://github.com | gunzip > /usr/local/bin/chisel && \
    chmod +x /usr/local/bin/chisel

COPY Caddyfile /etc/caddy/Caddyfile

EXPOSE 10000

CMD sh -c "chisel server --port 8080 --reverse --auth user:Arnav@09082012 & caddy run --config /etc/caddy/Caddyfile"
