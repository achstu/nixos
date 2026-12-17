#!/usr/bin/env bash
case "$(printf 'Wi-Fi\nBluetooth\nDyski\nDźwięk' | fzf --reverse)" in
  Wi-Fi)     exec nmtui ;;
  Bluetooth) exec bluetui ;;
  Dyski)     exec bashmount ;;
  Dźwięk)    exec pulsemixer ;;
esac
