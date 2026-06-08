# Dockerfile
FROM docker.io/mirakc/mirakc:debian AS repo
RUN apt-get update && apt-get install -y wget dpkg libpcsclite1
RUN ls /usr/local/bin
RUN mkdir /recisdb
RUN wget https://github.com/kazuki0824/recisdb-rs/releases/download/1.2.4/recisdb_1.2.4-1_amd64.deb -O recisdb.deb
RUN dpkg -i recisdb.deb

FROM gcr.io/distroless/base-nossl
COPY --from=repo /usr/local/bin /usr/local/bin/
COPY --from=repo /usr/bin/recisdb /usr/bin/
COPY --from=repo /usr/lib/x86_64-linux-gnu/libpcsclite.so.1 /usr/lib/x86_64-linux-gnu/
COPY --from=repo /usr/lib/x86_64-linux-gnu/libpcsclite_real.so.1 /usr/lib/x86_64-linux-gnu/

ENV MIRAKC_CONFIG=/etc/mirakc/config.yml
ENV MIRAKC_BUILD_PROFILE=$PROFILE
EXPOSE 40772
ENTRYPOINT ["/usr/local/bin/mirakc"]
