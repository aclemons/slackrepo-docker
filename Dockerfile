# syntax=docker/dockerfile:1.29.0@sha256:572cebbc2b15e6f84c077742952674889cb63cd5e9b80abdffcbe587b6f19183

FROM aclemons/slackware:15.0-full@sha256:653a3527ef5f54d6832badc12d61a6e421c1d680b59edf7a19b93c80259da088

COPY scripts/install_slackrepo.sh /
RUN ./install_slackrepo.sh && rm /install_slackrepo.sh

CMD ["su", "-"]
