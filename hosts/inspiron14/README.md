całość zajmie ok 30-60 minut w zależności od szybkości internetu i urządzeń.

# na twoim komputerze

otwórz ten link w przeglądarce:
```
https://channels.nixos.org/nixos-26.11/latest-nixos-minimal-x86_64-linux.iso
```
to powino pobrać plik ISO (około 1.6 GB, więc może trochę potrwać).

- włóż pendrvie do komputera (minimum 4GB) **UWAGA** upewnij się że na pendrive nie ma żadnych danych, zostaną one wyczyszczone (najlepiej użyj pustego pendrivea)

- pobierz program `https://etcher.io/`, 

# na komputerze Zosi

- podłącz komputer do zasilania
- Włóż pendrive z NixOS i uruchom laptopa (F12 → wybierz pendrive).

## 2. Połączenie z internetem w instalatorze

Po uruchomieniu NixOS:

```bash
nmtui
```

Następnie wybierz `Activate a connection`, a potem wybierz waszą sieć domową i wpisz hasło (nawigacja: strzałi i enter, czasem tab, ogarniesz)

## 3. Sprawdzenie dysku

```bash
lsblk -o NAME,SIZE,MODEL
```

Dysk systemowy powinien nazywać się **`/dev/nvme0n1`**. Jeśli nazwa jest inna,
**zatrzymaj się** i skontaktuj się z nami - nie kontynuuj.

## 4. Instalacja NixOS

⚠️ **Ten krok kasuje cały dysk.**

```bash
sudo nix --extra-experimental-features 'nix-command flakes' \
  run github:nix-community/disko -- \
  --mode disko --flake github:achstu/nixos#inspiron14

sudo nixos-install --flake github:achstu/nixos#inspiron14
```

Instalator może zapytać o hasło administratora (root). Ustaw **tymczasowe hasło** i zapisz je —
będzie potrzebne do pierwszego logowania po restarcie.

Po zakończeniu wyjmin pendrive i wpisz:

```bash
sudo reboot
```

## Pierwsze uruchomienie

Zaloguj się jako **`root`** hasłem ustawionym podczasinstalacji.

### Połącz WiFi ponownie

Po instalacji połączenie WiFi z instalatora nie zawsze jest skopiowane do
docelowego systemu. Połącz się ponownie:

```bash
nmtui
```

Wybierz sieć, podaj hasło, połącz. Sprawdź:

## 6. Dołączenie do Tailscale

### Wariant A — jednorazowy klucz (zalecany)

Właściciel serwera generuje w panelu Tailscale jednorazowy klucz
(`tag:server`, krótki czas ważności) i przekazuje go Tobie. Uruchom:

```bash
export AUTH=tskey-auth-ka9HK6AAes11CNTRL-Us7trY7X9k3Bts648kXbk3QGme7CjQhtS
tailscale up --authkey=$AUTH --hostname=inspiron14
```

Wyślij mi wyniki poleceń:

- wynik `tailscale ip -4`,
- wynik `tailscale status`,
- wynik `systemctl status immich --no-pager`,
- tymczasowe hasło roota,
- informację, czy wystąpiły jakieś błędy.

