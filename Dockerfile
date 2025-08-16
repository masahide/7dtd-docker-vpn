FROM vinanrra/7dtd-server:v0.7.3

RUN apt update -y && \
    apt install -y --no-install-recommends \
    net-tools \
    dnsutils \
    iputils-ping \
    net-tools \
    dnsutils \
    openresolv \
    openvpn \
    && apt clean && \
    rm -rf /tmp/* /var/lib/apt/lists/* /var/tmp/*

COPY --chmod=755 update-resolv-conf.sh /etc/openvpn/
COPY --chmod=755 openvpn.sh /home/sdtdserver/

ENTRYPOINT ["/home/sdtdserver/openvpn.sh"]
