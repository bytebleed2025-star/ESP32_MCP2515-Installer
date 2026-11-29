param(
    [string]$Port = "",
    [switch]$SkipErase
)

$ErrorActionPreference = "Stop"
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$fw   = Join-Path $here "firmware\ESP32_MCP2515_v1.4_merged.bin"

Write-Host ""
Write-Host "ESP32_MCP2515 installer" -ForegroundColor Cyan
Write-Host "-----------------------"

if (-not (Test-Path $fw)) {
    Write-Host "Firmware tidak ditemukan: $fw" -ForegroundColor Red
    Write-Host "Unduh repo installer lengkap (zip) lalu jalankan lagi."
    exit 1
}

# --- python ---
$python = $null
foreach ($cand in @("python", "py")) {
    $c = Get-Command $cand -ErrorAction SilentlyContinue
    if ($c) { $python = $c.Source; break }
}
if (-not $python) {
    Write-Host "Python 3 tidak ditemukan." -ForegroundColor Red
    Write-Host "Install dari https://www.python.org/downloads/ (centang 'Add to PATH'), lalu jalankan lagi."
    exit 1
}

# --- esptool ---
Write-Host "Cek esptool..."
& $python -c "import esptool" 2>$null
if ($LASTEXITCODE -ne 0) {
    Write-Host "esptool belum ada, menginstall..." -ForegroundColor Yellow
    & $python -m pip install --upgrade esptool
    if ($LASTEXITCODE -ne 0) { Write-Host "Gagal install esptool." -ForegroundColor Red; exit 1 }
}

# --- auto port ---
if (-not $Port) {
    $ports = @(& $python -c "import serial.tools.list_ports as p;print('\n'.join(sorted(x.device for x in p.comports())))" 2>$null) |
             Where-Object { $_ -match '^COM\d+$' }
    if ($ports.Count -eq 1) {
        $Port = $ports[0]
        Write-Host "Port terdeteksi: $Port" -ForegroundColor Green
    } elseif ($ports.Count -gt 1) {
        Write-Host "Beberapa port ditemukan:" -ForegroundColor Yellow
        $ports | ForEach-Object { Write-Host "  $_" }
        $Port = Read-Host "Masukkan port (contoh COM5)"
    } else {
        $Port = Read-Host "Port tidak terdeteksi. Masukkan port (contoh COM5)"
    }
}

$base = @("-m", "esptool", "--chip", "esp32", "-p", $Port, "-b", "460800")

if (-not $SkipErase) {
    Write-Host ""
    Write-Host "1/2  Erase flash..." -ForegroundColor Cyan
    & $python @base erase_flash
    if ($LASTEXITCODE -ne 0) { Write-Host "Erase gagal. Cek port/kabel." -ForegroundColor Red; exit 1 }
}

Write-Host ""
Write-Host "2/2  Tulis firmware @0x0..." -ForegroundColor Cyan
& $python @base write_flash 0x0 $fw
if ($LASTEXITCODE -ne 0) { Write-Host "Flash gagal." -ForegroundColor Red; exit 1 }

Write-Host ""
Write-Host "Selesai." -ForegroundColor Green
Write-Host "1. Cabut-colok USB"
Write-Host "2. Sambungkan ke Wi-Fi: YASMIN_CAN_Sniffer_AP (password 12345678)"
Write-Host "3. Buka http://192.168.4.1"
