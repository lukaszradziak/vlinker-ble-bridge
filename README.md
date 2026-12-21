# vLinker BLE Bridge

Native BLE-to-TCP bridge for the vLinker MC+ and FORScan (Wine/Sikarugir) on macOS, with no external dependencies.

## Usage

Requires Apple Command Line Tools (`xcode-select --install`).

```sh
make app
```

Copy `build/vLinker BLE Bridge.app` to Applications and launch it. For the terminal version, run `make run`.

Once the bridge reports `READY`, configure FORScan to use **WiFi**, IP `127.0.0.1`, port `35000`. Keep the bridge running during diagnostics.

`make` builds the program; `make clean` removes build files. Close the app or press Ctrl+C in the terminal to stop.

Tested with vLinker MC+ and FORScan 2.3.73. Configuration writes and firmware updates have not been verified.

## Sources

https://gist.github.com/gangstead/7f4047145aee48957219cbb4c77c3489
