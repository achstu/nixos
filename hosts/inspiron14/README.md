Całość zajmie ok. 30–60 minut w zależności od szybkości internetu i urządzeń.

# na twoim komputerze

Otwórz ten link w przeglądarce:
```
https://channels.nixos.org/nixos-26.11/latest-nixos-minimal-x86_64-linux.iso
```
To powinno pobrać plik ISO (około 1.6 GB, więc może trochę potrwać).

- Włóż pendrive do komputera (minimum 4 GB). **UWAGA:** dane na pendrive zostaną wyczyszczone — najlepiej użyj pustego.
- Pobierz program `https://etcher.io/` i nagraj ISO na pendrive.

# na komputerze Zosi

- Podłącz komputer do zasilania.
- Włóż pendrive z NixOS i uruchom laptopa (F12 → wybierz pendrive).

## 1. Połączenie z internetem w instalatorze

Po uruchomieniu NixOS:

```bash
nmtui
```

Wybierz `Activate a connection`, potem waszą sieć domową i wpisz hasło (nawigacja: strzałki i enter, czasem tab).

Sprawdź:

```bash
ping -c 3 github.com
```

## 2. Sprawdzenie dysku

```bash
lsblk -o NAME,SIZE,MODEL
```

Dysk systemowy powinien nazywać się **`/dev/nvme0n1`**. Jeśli nazwa jest inna, **zatrzymaj się** i skontaktuj się z nami — nie kontynuuj.

## 3. Instalacja NixOS

⚠️ **Ten krok kasuje cały dysk.**

```bash
sudo nix --extra-experimental-features 'nix-command flakes' \
  run github:nix-community/disko -- \
  --mode disko --flake github:achstu/nixos#inspiron14

sudo nixos-install --flake github:achstu/nixos#inspiron14
```

Instalator może zapytać o hasło administratora (root). Ustaw **tymczasowe hasło** i zapisz je — będzie potrzebne do pierwszego logowania po restarcie.

Po zakończeniu wyjmij pendrive i wpisz:

```bash
sudo reboot
```

## 4. Pierwsze uruchomienie

Zaloguj się jako **`root`** hasłem ustawionym podczas instalacji.

### Połącz WiFi ponownie

Po instalacji połączenie WiFi z instalatora nie zawsze jest skopiowane do docelowego systemu. Połącz się ponownie:

```bash
nmtui
```

Wybierz sieć, podaj hasło, połącz. Sprawdź:

```bash
ping -c 3 github.com
```

## 5. Dołączenie do Tailscale

### jednorazowy klucz

Właściciel serwera generuje w panelu Tailscale jednorazowy klucz (`tag:server`, krótki czas ważności) i przekazuje go Tobie. Uruchom:

```bash
export AUTH=<TU-WKLEJ-KLUCZ>
tailscale up --authkey=$AUTH --hostname=inspiron14
```

Sprawdź i wyślij mi wyniki:

```bash
tailscale ip -4
tailscale status
systemctl status immich --no-pager
```

Dodatkowo wyślij:

- tymczasowe hasło roota,
- informację, czy wystąpiły jakieś błędy.
