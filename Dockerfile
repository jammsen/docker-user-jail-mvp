FROM ubuntu:26.04@sha256:53958ec7b67c2c9355df922dd08dbf0360611f8c3cdb656875e81873db9ffdba

ENV PUID=7351
ENV PGID=2431

RUN apt-get update \
    && apt-get install -y gosu --no-install-recommends \
    && apt-get autoremove -y \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

# Optional: pre-create a user and group to simulate a base image that already ships with one.
# Uncomment to test the "Found user / Found group" path in entrypoint.sh.
# Comment back out to test the "NOT found, creating it" path.
# RUN groupadd steam --gid ${PGID} \
#     && useradd -g steam -m -d /home/steam -s /bin/bash steam --uid ${PUID}

COPY --chmod=744 entrypoint.sh /

ENTRYPOINT ["./entrypoint.sh"]