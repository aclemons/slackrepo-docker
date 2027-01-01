# syntax=docker/dockerfile:1.29.0@sha256:572cebbc2b15e6f84c077742952674889cb63cd5e9b80abdffcbe587b6f19183

FROM aclemons/slackware:15.0-full@sha256:9c8855a4a5d89e49cb789f5fd4cb474810ddcfaba5550251d691fc576f8bc200

COPY scripts/install_slackrepo.sh /
RUN ./install_slackrepo.sh && rm /install_slackrepo.sh

CMD ["su", "-"]
