# -- base image --
FROM debian:12-slim

ARG CONTDIR=/var/opt/cprocsp
ARG VERSION
ARG CPROTAR

# -- sep PATH for cprocsp binaries --
ENV PATH="$PATH:/opt/cprocsp/bin/amd64:/opt/cprocsp/sbin/amd64"
ENV CPROCSP_VERSION="${VERSION}"

# -- declare volume for key containers --
VOLUME ${CONTDIR}

# -- install cryptopro packages --
RUN --mount=type=bind,source=${CPROTAR},target=/tmp/${CPROTAR} \
    cd /tmp/${CPROTAR} && ./install.sh

# -- list containers folder --
RUN test -d "${CONTDIR}" && ls -la ${CONTDIR}

COPY entrypoint.sh /
RUN chmod +x  /entrypoint.sh
ENTRYPOINT [ "/entrypoint.sh" ]

CMD [ "cpconfig", "-license", "-view" ]
