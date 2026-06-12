#/usr/bin/env bash

# Setup script for the rpi3_cablebox project, requires Raspberry Pi OS (trixie)
# 
# For this to work certain router configurations are needed: 
# 
# - current setup was created with dslite which is why the project needs
#   a stable ipv6 environment and will only be reachable via ipv6 from outsite the LAN
# - to access from the internet enable port forwarding for 443 and 80 everything else is
#   reachable via the httpd proxy (again only ipv6)
# - domain name is hosted by duckdns, to adjust the domain get a token from duckdns.org
#   and add it to .env (see .env.example)
# - fritzbox kills all dns requests to local addresses no matter the type of address 
#   so even a public ip gets rejected, add domain name here to circumvent:
#   http://fritz.box/#/network/settings/critical/dns-rebind-protection
#
# Wake-On-LAN: 
# 
# The MAC address is correct double checked, if its not working probably wol disabled in BIOS
# If BIOS not reachable check this: 
# Advanced -> System Agent Configuration -> Graphics Configuration
# In there, two settings matter:
# - Primary Display — change this to PCIE. This tells the board to send the BIOS/POST screen 
#   through the graphics card instead of the integrated graphics.
# - iGPU Multi-Monitor — set this to Enabled. This keeps the motherboard's video ports alive 
#   even with the GPU installed, so you'll always have a backup way into the BIOS.
#
# Fix BIOS blackscreen on ASUS HERO VII: 
# Save with F10, power off, reinstall the GPU, plug the monitor back into the GPU, and the BIOS screen should 
# now appear there.
# If you set Primary Display to PCIE and the GPU still shows a black screen at BIOS (but Windows works), 
# the next thing to check is the CSM setting under Boot → CSM (Compatibility Support Module).
# Some graphics cards won't display during POST in pure UEFI mode and need Launch CSM set to Enabled — 
#  the Windows driver hides this problem later, which is why Windows looks fine but the firmware screen is black.

SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &>/dev/null && pwd)
set -x
set -euo pipefail
trap 'a=$BASH_SOURCE; b=$LINENO; c=${BASH_COMMAND}; >&2 echo "$a:$b: $c failed"' ERR


if [[ "${1:-}" == "-h" ]]; then
    echo "Setup script for for the raspberry pi, requires sudo."
fi

sudo apt-get update -y && sudo apt-get upgrade -y
sudo apt-get install -y $( cat apt.list )

cd "$SCRIPT_DIR"

# Configure systemd to only store logs on tmpfs (to conserve sd card lifetime)
sudo cp ./systemd/journald.conf /etc/systemd/
sudo systemctl daemon-reload

# Configure SSH
if [[ ! -f ./ssh/ssh_host_ed25519_key ]]; then
	./ssh/generate-host-keys.sh
fi
sudo cp -r ./ssh/* /etc/ssh/
mkdir -p ~/.ssh/
cp -r ./ssh/.ssh/* ~/.ssh/
sudo systemctl restart ssh

# Setup remote connect via VNC
# Guacamole needs passwordless authentication
# https://github.com/any1/wayvnc/issues/277
sudo raspi-config nonint do_vnc 0
sudo cp -r ./wayvnc/* /etc/wayvnc/
sudo systemctl restart wayvnc

# Configure static ip address to desktop
sudo nmcli connection modify "netplan-eth0" \
  ipv4.method manual \
  ipv4.addresses 10.0.0.1/24 

# Enable IPv6 on WiFi (required for LAN + remote access)
sudo nmcli connection modify "netplan-wlan0-FRITZ!Box 6490 Cable" \
  ipv6.method auto \
  ipv6.never-default no

# Start the compose stack on boot (podman-restart.service only restarts
# containers with restart-policy=always, so most of our unless-stopped
# services would stay down after reboot without this unit).
loginctl enable-linger "$USER"
mkdir -p ~/.config/systemd/user
sed "s|@PROJECT_DIR@|$SCRIPT_DIR|g" "$SCRIPT_DIR/systemd/pi-config-containers.service" \
  > ~/.config/systemd/user/pi-config-containers.service
systemctl --user daemon-reload
systemctl --user enable --now pi-config-containers.service

sudo bash ./rgpiod/setup.sh

# Host avahi-daemon binds UDP 5353 and breaks Homebridge mDNS (UI Accessories tab stays empty)
sudo systemctl disable --now avahi-daemon 2>/dev/null || true

# Setup firewall with port redirection for httpd
sudo cp nftables.conf /etc/nftables.conf
sudo systemctl enable --now nftables
# Manual: sudo nft -f nftables.conf 

# Enable all container services
podman compose up -d

# Cleanup
# podman image prune -a -f --filter "until=168h"
