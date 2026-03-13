# LagSwitch

A Windows tool that lets you instantly cut and restore your network connection at the press of a button or hotkey — just like a hardware lag switch, but in software.

## Features

- Instant network cut/restore via GUI button or configurable hotkey
- Randomized or fixed block/unblock intervals for automated switching
- Keyboard hold support (holds the cut while a key is pressed)
- Oscilloscope-style live status waveform
- Session statistics (switch count, total cut time, errors)
- Scrollable event log
- Portable single `.exe` via PyInstaller

## Requirements

- Windows 10 / 11
- Python 3.10+ (for building from source)
- Administrator rights (required to modify Windows Firewall rules)

## Build from Source

1. Clone the repo
2. Make sure Python is installed and available via the `py` launcher
3. Run `build_exe.bat` as Administrator — it will install all dependencies and produce `dist\LagSwitch.exe`

```
build_exe.bat
```

Dependencies installed automatically by the build script:
- PyQt6
- psutil
- Pillow
- PyInstaller

## Usage

Run `LagSwitch.exe` as Administrator.

> **Note:** The tool uses `netsh advfirewall` to add and remove Windows Firewall rules. It will not work without elevated privileges.

## How it works

LagSwitch adds a Windows Firewall block rule for all traffic when activated, and removes it when deactivated. It does not modify any existing firewall rules.

## License

MIT License — see [LICENSE](LICENSE)
