#!/bin/bash
set -eu
export PASSWORD="${PASSWORD:-${Password:-}}"
: "${HOST:?Database host required}" "${USER:?Database user required}" "${PASSWORD:?Database password required}" "${DB_NAME:?Database name required}" "${ODOO_MASTER_PASSWORD:?Master password required}"
CONFIG=$(mktemp)
chmod 600 "$CONFIG"
cat > "$CONFIG" <<EOF
[options]
admin_passwd = ${ODOO_MASTER_PASSWORD}
db_host = ${HOST}
db_port = ${DB_PORT:-5432}
db_user = ${USER}
db_password = ${PASSWORD}
db_name = ${DB_NAME}
dbfilter = ^${DB_NAME}$
list_db = False
proxy_mode = True
workers = 0
max_cron_threads = 0
http_port = ${PORT:-8069}
addons_path = /usr/lib/python3/dist-packages/odoo/addons,/mnt/extra-addons,/opt/oca/stock,/opt/oca/reporting,/opt/oca/server,/opt/oca/usability,/opt/oca/web
EOF
exec odoo -c "$CONFIG" -i olive_mill
