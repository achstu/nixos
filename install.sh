#!/usr/bin/env bash
set -euo pipefail

FLAKE="${FLAKE:-github:achstu/nixos#inspiron14}"

mapfile -t SSIDS < <(
  nmcli --terse --fields SSID device wifi list |
    awk 'NF && !seen[$0]++'
)

PS3='Wybierz sieć: '
select SSID in "${SSIDS[@]}"; do
  [[ -n $SSID ]] && break
done

read -rp 'Hasło Wi-Fi: ' WIFI_PASSWORD
if ! nmcli device wifi connect "$SSID" password "$WIFI_PASSWORD"; then
  echo "Nie udało się połączyć z siecią „$SSID”." >&2
  exit 1
fi

if ! curl --silent --fail --max-time 10 --output /dev/null https://1.1.1.1; then
  echo "Brak dostępu do internetu po połączeniu z siecią „$SSID”." >&2
  exit 1
fi

echo "Połączono z siecią „$SSID” i potwierdzono dostęp do internetu."


read -rsp 'Wpisz klucz: ' AUTH
printf '\n'

[[ $AUTH == tskey-auth-* ]] || {
  printf 'Błąd: klucz musi zaczynać się od tskey-auth-\n' >&2
  exit 1
}

nix --extra-experimental-features 'nix-command flakes' \
  run github:nix-community/disko -- \
  --mode destroy,format,mount --yes-wipe-all-disks --flake "$FLAKE"

install -d -m 0700 /mnt/var/lib/tailscale
(umask 077 && printf '%s' "$AUTH" >/mnt/var/lib/tailscale/authkey)

nixos-install --flake "$FLAKE" --no-root-passwd

printf '\nGotowe. Zrestartuj: reboot\n'
