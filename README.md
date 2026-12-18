<p align="center">
  <img width="150" alt="OfficeOffline" src="https://github.com/user-attachments/assets/c6c8cdb8-6624-4a25-a889-022157d90527" />
</p>

# Office Offline Installer

Interactive Batch script (`.bat`) for downloading and installing Microsoft Office using the official **Office Deployment Tool (ODT)**.

## What it does
- **Editions:** Microsoft 365 Apps (Business & Enterprise E3/E5), Office LTSC 2021 Pro Plus, and Office LTSC 2024 Pro Plus.
- **Modes:** Download + Install, Install only (offline), or Download only.
- **Architecture:** Auto-detects Windows (`64-bit` / `32-bit`) with a quick toggle.
- **Custom Apps:** Pick which apps to install (Word, Excel, PowerPoint, Outlook, OneNote, Access, Publisher, OneDrive, Teams) and remembers your last selection.
- **Existing Office Detection:** Detects Click-to-Run installs and lets you remove them first or install over them.
- **Cleanup:** Built-in menu to delete downloaded offline folders and temporary XML files.

## Requirements
- Windows 10 / 11
- Administrator privileges (for installing)
- Official `setup.exe` from the [Microsoft Office Deployment Tool](https://www.microsoft.com/en-us/download/details.aspx?id=49117)

## How to install and set up
1. Create a new folder on your PC (for example, `C:\OfficeOffline`).
2. Download `Office.bat` from this repository:
   - Go to **Releases** and download `Office.bat` directly, **or** click `Office.bat` in the file list and use **Download raw file**.
3. Download the official Office Deployment Tool from Microsoft and extract/copy `setup.exe` into the same folder.
4. Confirm your folder looks like this:
   ```text
   OfficeOffline/
   ├── Office.bat
   └── setup.exe
5. Right-click `Office.bat` and select Run as administrator.
6. Follow the on-screen menu to pick the edition, action, architecture, and apps.

## Notes
Default language in the script is pt-pt (edit set "LANG_ID=pt-pt" near the top of Office.bat to change it).

setup.exe is not included in this repository.

This script does not activate Office licenses.
