FROM alpine:3.23

RUN apk add --no-cache bash frr iproute2 iputils

COPY conf/entrypoint.sh /usr/local/bin/router-entrypoint

RUN chmod 755 /usr/local/bin/router-entrypoint

CMD ["/usr/local/bin/router-entrypoint"]
