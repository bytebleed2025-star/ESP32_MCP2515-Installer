# ESP32_MCP2515 — Installer

Public **installer / download** page for the ESP32_MCP2515 CAN sniffer firmware.

> Firmware is distributed as a compiled binary. **Source code is private.**

## Install (browser — easiest)

1. Open **https://bytebleed2025-star.github.io/ESP32_MCP2515-Installer/**
2. Use **Chrome or Edge** (desktop, Web Serial support)
3. Connect the ESP32 via a **data** USB cable
4. Click **Install firmware**, pick the COM port, wait ~30 s

## Install (manual / esptool)

```bash
pip install esptool
esptool.py --chip esp32 -p COM5 -b 460800 erase_flash
esptool.py --chip esp32 -p COM5 -b 460800 write_flash 0x0 "ESP32_MCP2515_v1.4_merged.bin"
```

Windows users can also run `install-windows.bat` (needs Python 3).

## After flashing

| | |
|---|---|
| Wi-Fi AP | `YASMIN_CAN_Sniffer_AP` |
| Password | `12345678` |
| Dashboard | http://192.168.4.1 or http://can.local |
| Serial | 115200 baud |

## Hardware

| MCP2515 | ESP32 (DOIT DevKit V1) |
|---|---|
| VCC | 5 V |
| GND | GND |
| CS | GPIO 5 |
| SCK | GPIO 18 |
| MISO | GPIO 19 |
| MOSI | GPIO 23 |

CAN bus: CANH/CANL with **120 Ω** termination at both ends.

## Features (v1.4)

- CAN sniffer 11-bit and 29-bit, live table, changed-byte highlight, CSV export
- OBD-II decoding (Mode 01 / 03 / 09): RPM, speed, coolant, throttle, MAF, fuel, battery, VIN, DTC
- OBD poller, listen-only mode
- `.dbc` upload in the browser (Motorola/Intel bit order, signed, VAL_ tables, mux) with saved-per-vehicle storage and a compatibility score
- Frame injection (STD/EXT/RTR), bus load, TEC/REC/EFLG diagnostics

## Verify download

| | |
|---|---|
| File | `firmware/ESP32_MCP2515_v1.4_merged.bin` |
| Size | 1,204,224 bytes |
| MD5 | `439FD37111DC0E0A4D36829C2D536648` |
| SHA-256 | `4793305913ED8E1F4359FE89B7895D10335DCF12E36E9BD2F746ECBC51214B2C` |

Full history: [Releases](../../releases).

## License

Firmware binary — all rights reserved. Redistribution only via the official releases in this repository.
