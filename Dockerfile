FROM odoo:14.0
USER root
RUN printf '%s\n' 'deb http://archive.debian.org/debian buster main' 'deb http://archive.debian.org/debian-security buster/updates main' > /etc/apt/sources.list && apt-get -o Acquire::Check-Valid-Until=false update && apt-get install -y --no-install-recommends git libreoffice-writer libreoffice-calc && rm -rf /var/lib/apt/lists/*
RUN pip3 install --no-cache-dir py3o.template py3o.formats astor
RUN mkdir -p /opt/oca && git clone --depth 1 -b 14.0 https://github.com/OCA/stock-logistics-workflow.git /opt/oca/stock && git clone --depth 1 -b 14.0 https://github.com/OCA/reporting-engine.git /opt/oca/reporting && git clone --depth 1 -b 14.0 https://github.com/OCA/server-tools.git /opt/oca/server && git clone --depth 1 -b 14.0 https://github.com/akretion/odoo-usability.git /opt/oca/usability && git clone --depth 1 -b 14.0 https://github.com/OCA/web.git /opt/oca/web
COPY olive_mill /mnt/extra-addons/olive_mill
COPY demo-start.sh /usr/local/bin/demo-start
RUN chmod 755 /usr/local/bin/demo-start
USER odoo
EXPOSE 8069
ENTRYPOINT ["/usr/local/bin/demo-start"]
