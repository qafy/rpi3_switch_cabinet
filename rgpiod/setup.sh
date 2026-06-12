#!/usr/bin/env bash
# https://github.com/ebaauw/homebridge-rpi/wiki/Install-and-Configure-%60rgpiod%60
set -euo pipefail

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)
ROOT_ENV="${SCRIPT_DIR}/../.env"
LEGACY_ENV="${SCRIPT_DIR}/.env"

upsert_env_var() {
	local file=$1
	local key=$2
	local value=$3

	if [[ ! -f "${file}" ]]; then
		touch "${file}"
		chmod 600 "${file}"
	fi

	if grep -q "^${key}=" "${file}"; then
		sed -i "s|^${key}=.*|${key}=${value}|" "${file}"
	else
		printf '%s=%s\n' "${key}" "${value}" >> "${file}"
	fi
}

if [[ -f "${LEGACY_ENV}" ]]; then
	set -a
	# shellcheck disable=SC1091
	source "${LEGACY_ENV}"
	set +a
fi

if [[ -f "${ROOT_ENV}" ]]; then
	set -a
	# shellcheck disable=SC1091
	source "${ROOT_ENV}"
	set +a
fi

LG_USER="${LG_USER:-homebridge-rpi}"

if [[ -z "${LG_PASS:-}" ]]; then
	LG_PASS=$(openssl rand -base64 24 | tr -d '/+=' | head -c 32)
	if ! grep -q '^# rgpiod' "${ROOT_ENV}" 2>/dev/null; then
		printf '\n# rgpiod / homebridge-rpi plugin\n' >> "${ROOT_ENV}"
	fi
	upsert_env_var "${ROOT_ENV}" "LG_USER" "${LG_USER}"
	upsert_env_var "${ROOT_ENV}" "LG_PASS" "${LG_PASS}"
	chmod 600 "${ROOT_ENV}"
	if [[ -n "${SUDO_USER:-}" ]]; then
		chown "${SUDO_USER}:${SUDO_USER}" "${ROOT_ENV}"
	fi
	echo "Created LG_PASS in ${ROOT_ENV}."
elif [[ -f "${LEGACY_ENV}" ]] && ! grep -q '^LG_PASS=' "${ROOT_ENV}" 2>/dev/null; then
	if ! grep -q '^# rgpiod' "${ROOT_ENV}" 2>/dev/null; then
		printf '\n# rgpiod / homebridge-rpi plugin\n' >> "${ROOT_ENV}"
	fi
	upsert_env_var "${ROOT_ENV}" "LG_USER" "${LG_USER}"
	upsert_env_var "${ROOT_ENV}" "LG_PASS" "${LG_PASS}"
	chmod 600 "${ROOT_ENV}"
	if [[ -n "${SUDO_USER:-}" ]]; then
		chown "${SUDO_USER}:${SUDO_USER}" "${ROOT_ENV}"
	fi
	echo "Migrated rgpiod credentials from ${LEGACY_ENV} to ${ROOT_ENV}."
fi

sudo sed -i \
	-e 's/^DAEMON_OPTS="-l"$/DAEMON_OPTS="-x"/' \
	-e 's/^#DAEMON_OPTS="-x"$/DAEMON_OPTS="-x"/' \
	/etc/default/rgpiod

sudo install -d -m 755 /var/lib/rgpiod/cgi
sed "s/__LG_USER__/${LG_USER}/g" "${SCRIPT_DIR}/permits" | sudo tee /var/lib/rgpiod/permits > /dev/null
sudo chmod 644 /var/lib/rgpiod/permits
printf '%s=%s\n' "${LG_USER}" "${LG_PASS}" | sudo tee /var/lib/rgpiod/.lg_secret > /dev/null
sudo chmod 600 /var/lib/rgpiod/.lg_secret
sudo install -m 755 "${SCRIPT_DIR}/cgi/getState" /var/lib/rgpiod/cgi/getState

sudo systemctl enable --now rgpiod
sudo systemctl restart rgpiod

# rgs reads the client password from ~/.lg_secret (not LG_PASS). Homebridge-rpi
# uses LG_USER/LG_PASS from the container env instead.
CLIENT_USER="${SUDO_USER:-root}"
CLIENT_HOME=$(getent passwd "${CLIENT_USER}" | cut -d: -f6)
if [[ -n "${CLIENT_HOME}" && -d "${CLIENT_HOME}" ]]; then
	printf '%s=%s\n' "${LG_USER}" "${LG_PASS}" > "${CLIENT_HOME}/.lg_secret"
	chmod 600 "${CLIENT_HOME}/.lg_secret"
	chown "${CLIENT_USER}:${CLIENT_USER}" "${CLIENT_HOME}/.lg_secret"
fi

if ! sudo -u "${CLIENT_USER}" LG_USER="${LG_USER}" rgs sbc >/dev/null 2>&1; then
	echo "ERROR: rgpiod login failed for user ${LG_USER}." >&2
	echo "Check ${ROOT_ENV} and /var/lib/rgpiod/.lg_secret." >&2
	exit 1
fi

echo "rgpiod configured for user ${LG_USER}."
echo "Verify from the homebridge container:"
echo "  podman exec pi-config_homebridge_1 rpi -H 127.0.0.1:8889 state"
