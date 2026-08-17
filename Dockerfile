FROM zabbix/zabbix-server-pgsql:7.4-ubuntu-latest

USER root

# Install additional utilities if required
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        curl \
        vim \
        net-tools \
    && rm -rf /var/lib/apt/lists/*

USER zabbix
