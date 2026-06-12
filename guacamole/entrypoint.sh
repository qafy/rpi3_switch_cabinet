#!/bin/sh
# Render config, deploy /remote/, restore DB from SQL on start, dump on stop.
set -e

WEBAPPS=/opt/tomcat/webapps
SERVER_XML=/opt/tomcat/conf/server.xml
GUACAMOLE_DIR=/config/guacamole
TEMPLATE=/config/guacamole.properties.template
OUTPUT="${GUACAMOLE_DIR}/guacamole.properties"
BACKUP=/config/backups/guacamole_db.sql
PGDATA=/config/postgres

export GUACAMOLE_DB_HOST="${GUACAMOLE_DB_HOST:-localhost}"
export GUACAMOLE_DB_PORT="${GUACAMOLE_DB_PORT:-5432}"
export GUACAMOLE_DB_NAME="${GUACAMOLE_DB_NAME:-guacamole_db}"
export GUACAMOLE_DB_USER="${GUACAMOLE_DB_USER:-guacamole}"
export POSTGRES_USER="${GUACAMOLE_DB_USER}"
export POSTGRES_DB="${GUACAMOLE_DB_NAME}"
export POSTGRES_PASSWORD="${GUACAMOLE_DB_PASSWORD:-}"

if [ -z "${POSTGRES_PASSWORD}" ]; then
	echo "GUACAMOLE_DB_PASSWORD is not set (add it to .env)" >&2
	exit 1
fi

if [ ! -f "${TEMPLATE}" ]; then
	echo "Missing ${TEMPLATE}" >&2
	exit 1
fi

mkdir -p /config/backups

awk '
{
	line = $0
	gsub(/\$\{GUACAMOLE_DB_HOST\}/, ENVIRON["GUACAMOLE_DB_HOST"], line)
	gsub(/\$\{GUACAMOLE_DB_PORT\}/, ENVIRON["GUACAMOLE_DB_PORT"], line)
	gsub(/\$\{GUACAMOLE_DB_NAME\}/, ENVIRON["GUACAMOLE_DB_NAME"], line)
	gsub(/\$\{GUACAMOLE_DB_USER\}/, ENVIRON["GUACAMOLE_DB_USER"], line)
	gsub(/\$\{GUACAMOLE_DB_PASSWORD\}/, ENVIRON["GUACAMOLE_DB_PASSWORD"], line)
	print line
}
' "${TEMPLATE}" > "${OUTPUT}"

rm -rf "${WEBAPPS}/ROOT"

if [ -f "${WEBAPPS}/ROOT.war" ]; then
	mv "${WEBAPPS}/ROOT.war" "${WEBAPPS}/remote.war"
fi

if grep -q 'port="8080"' "${SERVER_XML}"; then
	sed -i 's/port="8080"/port="8083"/' "${SERVER_XML}"
fi

dump_db() {
	if [ ! -f "${PGDATA}/PG_VERSION" ]; then
		return 0
	fi
	echo "Dumping Guacamole database to ${BACKUP}"
	pg_dump -U "${POSTGRES_USER}" --clean --if-exists "${POSTGRES_DB}" > "${BACKUP}.tmp"
	mv "${BACKUP}.tmp" "${BACKUP}"
}

shutdown() {
	dump_db
	if [ -n "${SUPERVISOR_PID:-}" ]; then
		kill -TERM "${SUPERVISOR_PID}" 2>/dev/null || true
		wait "${SUPERVISOR_PID}" 2>/dev/null || true
	fi
	exit 0
}

trap shutdown TERM INT

echo "Preparing Guacamole config"
/usr/local/bin/_startup.sh

echo "Starting temporary PostgreSQL for database preparation"
/usr/local/bin/_postgres.sh postgres &

while ! nc -z localhost 5432; do
	sleep 1
done

if [ -f "${BACKUP}" ]; then
	echo "Restoring Guacamole database from ${BACKUP}"
	psql -U "${POSTGRES_USER}" -d "${POSTGRES_DB}" -v ON_ERROR_STOP=1 -f "${BACKUP}"
	mkdir -p /config/db_check
	echo "${GUAC_VER:-1.6.0}" > /config/db_check/.database-version
else
	echo "No SQL backup found, initializing schema"
	gosu postgres bash -c '/usr/local/bin/_post_startup.sh'
fi

echo "DB preparation finished, stopping temporary PostgreSQL"
gosu postgres /bin/sh -c 'pg_ctl -D "$PGDATA" -m fast -w stop' || true

echo "Starting Guacamole services"
/usr/bin/supervisord -c /etc/supervisord.conf &
SUPERVISOR_PID=$!
wait "${SUPERVISOR_PID}"
