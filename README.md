# vLinker BLE Bridge

Natywny mostek BLE → TCP dla vLinkera MC+ i FORScan (Wine/Sikarugir) na macOS, bez zewnętrznych bibliotek.

## Uruchomienie

Wymaga narzędzi Apple Command Line Tools (`xcode-select --install`).

```sh
make run
```

Po komunikacie `READY` ustaw w FORScan tryb **WiFi**, IP `127.0.0.1`, port `35000`. Zostaw mostek włączony podczas diagnostyki.

`make` buduje program, `make clean` usuwa build. Wyjście: Ctrl+C.

Sprawdzone z vLinker MC+ i FORScan 2.3.73; niezweryfikowane podczas zapisu konfiguracji i aktualizacji firmware.
