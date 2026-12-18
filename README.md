<p align="center">
  <img width="150" alt="OfficeOffline" src="https://github.com/user-attachments/assets/c6c8cdb8-6624-4a25-a889-022157d90527" />
</p>

# Office Offline Installer

Interactive Batch script (`.bat`) for downloading and installing Microsoft Office using the official **Office Deployment Tool (ODT)**.

## What it does
- **Editions:** Microsoft 365 Apps (Business & Enterprise E3/E5), Office LTSC 2021 Pro Plus, and Office LTSC 2024 Pro Plus.
- **Modes:** Download + Install, Install only (offline), or Download only.
- **Architecture:** Auto-detects Windows (`64-bit` / `32-bit`) with a quick toggle.
- **Custom Apps:** Pick exactly which apps to install (Word, Excel, PowerPoint, Outlook, OneNote, Access, Publisher, OneDrive, Teams) and remembers your last selection.
- **Existing Office Detection:** Detects Click-to-Run installs and lets you remove them first or install over them.
- **Cleanup:** Built-in menu to delete downloaded offline folders and temporary XML files.

## Requirements
- Windows 10 / 11
- Administrator privileges (for installing)
- Official `setup.exe` from the [Microsoft Office Deployment Tool](https://www.microsoft.com/en-us/download/details.aspx?id=49117)

## How to use
1. Place `setup.exe` in the same folder as `Office.bat`.
2. Right-click `Office.bat` and select **Run as administrator**.
3. Follow the on-screen menu to pick the edition, action, architecture, and apps.

## Notes
- Default language in the script is `pt-pt` (edit `set "LANG_ID=pt-pt"` at the top of `Office.bat` to change it).
- `setup.exe` is not included in this repository.

## License
This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.
