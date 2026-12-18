<p align="center">
  <img width="150" alt="OfficeOffline" src="https://github.com/user-attachments/assets/c6c8cdb8-6624-4a25-a889-022157d90527" />
</p>

# Office Offline Installer

Interactive Batch script (`.bat`) for downloading and installing Microsoft Office using the official **Office Deployment Tool (ODT)**.

## What it does
- **Editions:** Microsoft 365 Apps (Business & Enterprise E3/E5), Office LTSC 2021 Pro Plus, and Office LTSC 2024 Pro Plus.
- **Modes:**
  - **Download + Install** — requires an internet connection to download the files, then installs them.
  - **Install only (offline)** — no internet connection required; installs from the previously downloaded folder.
  - **Download only** — requires an internet connection; saves the Office files locally so you can copy the folder to other PCs and install offline.
- **Architecture:** Auto-detects Windows (`64-bit` / `32-bit`) with a quick toggle.
- **Custom Apps:** Pick which apps to install (Word, Excel, PowerPoint, Outlook, OneNote, Access, Publisher, OneDrive, Teams) and remembers your last selection.
- **Existing Office Detection:** Detects Click-to-Run installs and lets you remove them first or install over them.
- **Cleanup:** Built-in menu to delete downloaded offline folders and temporary XML files.

## Requirements
- Windows 10 / 11
- Administrator privileges (for installing)
- Official `setup.exe` from the [Microsoft Office Deployment Tool](https://www.microsoft.com/en-us/download/details.aspx?id=49117)
- **Internet connection:** required only when downloading the Office files (not required during offline installation)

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

Downloading files: When using Download + install or Download only, setup.exe downloads the Office installation files in the background without showing a progress bar. Wait until the script notifies you that the download is finished.

Offline deployment: After downloading, you can copy the entire folder (including the downloaded *_64bit / *_32bit subfolder) to another PC and run Install only without internet access.

Default language in the script is pt-pt (edit set "LANG_ID=pt-pt" near the top of Office.bat to change it).

setup.exe is not included in this repository.

This script does not activate Office licenses.

## License

This project is licensed under the MIT License — see the [LICENSE](https://github.com/josetristao53/OfflineOffice365_Installer?tab=MIT-1-ov-file) file for details.
