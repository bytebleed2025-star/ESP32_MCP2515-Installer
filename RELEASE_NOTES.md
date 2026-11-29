## v1.4 — DBC persistence + compatibility score

Firmware for **ESP32 DOIT DevKit V1 + MCP2515**.

### Baru di v1.4
- File `.dbc` disimpan di browser (IndexedDB) dan dimuat otomatis saat dashboard dibuka
- Dropdown DBC tersimpan, bisa dihapus
- **Skor kecocokan**: `cocok N% (x/y ID)` antara ID di bus dan ID di DBC
- Peringatan otomatis bila cocok < 25% (kemungkinan DBC mobil lain)

### Fitur utama
- Sniffer CAN 11-bit & 29-bit, change-highlight, CSV, filter
- OBD-II Mode 01/03/09: RPM, speed, coolant, throttle, MAF, fuel, battery, VIN, DTC
- OBD poller, listen-only, inject STD/EXT/RTR
- Bus load, TEC/REC/EFLG diagnostics
- UI tab: Monitor / Decoded / Send / Setup (mobile friendly)

### Install
1. Buka https://bytebleed2025-star.github.io/ESP32_MCP2515-Installer/ di Chrome/Edge desktop
2. Klik **Install firmware**, pilih port, tunggu selesai
3. Sambung ke Wi-Fi `YASMIN_CAN_Sniffer_AP` (password `12345678`)
4. Buka http://192.168.4.1

### File
`ESP32_MCP2515_v1.4_merged.bin` — flash di **0x0**

MD5: `439FD37111DC0E0A4D36829C2D536648`
SHA-256: `4793305913ED8E1F4359FE89B7895D10335DCF12E36E9BD2F746ECBC51214B2C`

Source code tidak dipublikasikan.
