# syntax=docker/dockerfile:1.29.0@sha256:572cebbc2b15e6f84c077742952674889cb63cd5e9b80abdffcbe587b6f19183

FROM aclemons/slackware:15.0-full@sha256:be6e72762a62c113e20ba227c7b2644bf29a4ad87d2a1791acaec720ab10058a

COPY scripts/install_slackrepo.sh /
RUN ./install_slackrepo.sh && rm /install_slackrepo.sh

CMD ["su", "-"]
