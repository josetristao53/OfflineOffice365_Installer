@echo off
chcp 65001 >nul
cd /d "%~dp0"
set "LANG_ID=pt-pt"
set "CFG=%~dp0last_apps.cfg"

rem ---- Architecture: follows this Windows by default ----
set "ARCH=64"
if /i "%PROCESSOR_ARCHITECTURE%"=="x86" if not defined PROCESSOR_ARCHITEW6432 set "ARCH=32"

rem ---- Apps (0 = not installed, 1 = installed). Nothing pre-selected. ----
set "N1=Word"              & set "I1=Word"              & set "S1=0"
set "N2=Excel"             & set "I2=Excel"             & set "S2=0"
set "N3=PowerPoint"        & set "I3=PowerPoint"        & set "S3=0"
set "N4=Outlook - classic" & set "I4=Outlook"           & set "S4=0"
set "N5=Outlook - new"     & set "I5=OutlookForWindows" & set "S5=0"
set "N6=OneNote"           & set "I6=OneNote"           & set "S6=0"
set "N7=Access"            & set "I7=Access"            & set "S7=0"
set "N8=Publisher"         & set "I8=Publisher"         & set "S8=0"
set "N9=OneDrive"          & set "I9=OneDrive"          & set "S9=0"
set "N10=Teams"            & set "I10=Teams"            & set "S10=0"

rem ---- Last app selection (saved in last_apps.cfg) ----
set "SAVED="
if exist "%CFG%" set /p SAVED=<"%CFG%"
set "ASKED="

if not exist "setup.exe" (
    echo setup.exe not found in this folder.
    pause
    exit /b
)

:EDITION
cls
echo ==================================================
echo   OFFICE OFFLINE INSTALLER
echo ==================================================
echo.
echo  [1] Microsoft 365 Apps - small / medium business
echo  [2] Microsoft 365 Apps - large business (E3 / E5)
echo  [3] Office LTSC 2021 Professional Plus
echo  [4] Office LTSC 2024 Professional Plus
echo.
echo  [C] Clean up (delete offline folders)
echo  [0] Exit
echo.
set "L="
set /p "L=Option: "
if "%L%"=="1" set "PRODUCT=O365BusinessRetail" & set "CHANNEL=Current" & goto ACTION
if "%L%"=="2" set "PRODUCT=O365ProPlusRetail" & set "CHANNEL=Current" & goto ACTION
if "%L%"=="3" set "PRODUCT=ProPlus2021Volume" & set "CHANNEL=PerpetualVL2021" & goto ACTION
if "%L%"=="4" set "PRODUCT=ProPlus2024Volume" & set "CHANNEL=PerpetualVL2024" & goto ACTION
if /i "%L%"=="C" goto CLEAN
if "%L%"=="0" exit /b
goto EDITION

:ACTION
set "TAG=%PRODUCT%_%ARCH%bit"
set "SRC=%~dp0%TAG%"
set "XML=%~dp0config_%TAG%.xml"
cls
echo ==================================================
echo   %PRODUCT% - %ARCH%-bit
echo ==================================================
echo.
echo  [1] Download + install
echo  [2] Install only
echo  [3] Download only
echo.
echo  [A] Architecture: %ARCH%-bit  (press A to change)
echo  [0] Back
echo.
set "ACT="
set /p "ACT=Option: "
if "%ACT%"=="0" goto EDITION
if /i "%ACT%"=="A" goto SWITCH
if "%ACT%"=="1" goto CHECKS
if "%ACT%"=="2" goto CHECKS
if "%ACT%"=="3" set "EXCLUDES=" & goto SUMMARY
goto ACTION

:SWITCH
if "%ARCH%"=="64" (set "ARCH=32") else (set "ARCH=64")
goto ACTION

:CHECKS
fltmc >nul 2>&1
if %errorLevel% neq 0 (
    echo.
    echo [ERROR] Installing needs administrator rights.
    echo Close this window, right-click Office.bat and choose Run as administrator.
    pause
    goto ACTION
)
if "%ARCH%"=="64" if /i "%PROCESSOR_ARCHITECTURE%"=="x86" if not defined PROCESSOR_ARCHITEW6432 (
    echo.
    echo [ERROR] This Windows is 32-bit. Press A to switch to 32-bit.
    pause
    goto ACTION
)
if "%ACT%"=="2" if not exist "%SRC%\Office\Data" (
    echo.
    echo [WARNING] No offline files for this edition in:
    echo %SRC%
    echo Use Download + install, or Download only, first.
    pause
    goto ACTION
)
goto APPS

:APPS
if defined ASKED goto PICK
set "ASKED=1"
if not defined SAVED goto PICK
for /f "tokens=1-10" %%a in ("%SAVED%") do (
    set "SV1=%%a" & set "SV2=%%b" & set "SV3=%%c" & set "SV4=%%d" & set "SV5=%%e"
    set "SV6=%%f" & set "SV7=%%g" & set "SV8=%%h" & set "SV9=%%i" & set "SV10=%%j"
)

:ASKSAVED
cls
echo ==================================================
echo   LAST TIME YOU CHOSE
echo ==================================================
echo.
for /l %%i in (1,1,10) do call :SHOWON %%i SV
echo.
echo  [1] Use the same apps
echo  [2] Choose again
echo  [0] Back
echo.
set "R="
set /p "R=Option: "
if "%R%"=="1" goto USESAVED
if "%R%"=="2" call :SETALL 0 & goto PICK
if "%R%"=="0" set "ASKED=" & goto ACTION
goto ASKSAVED

:USESAVED
for /l %%i in (1,1,10) do call :LOADSV %%i
goto BUILD

:PICK
cls
echo ==================================================
echo   CHOOSE THE APPS TO INSTALL
echo ==================================================
echo.
for /l %%i in (1,1,10) do call :SHOW %%i
echo.
echo  [X] = will be installed      [ ] = will NOT be installed
echo.
echo  --------------------------------------------------
echo   Type a number and press Enter to tick / untick it.
echo   Type A to tick all, N to untick all.
echo.
echo   FINISHED? Press Enter with nothing typed to continue.
echo   You will see a summary before anything starts.
echo  --------------------------------------------------
echo   [0] Back
echo.
set "P="
set /p "P=Number, A, N, or Enter to continue: "
if "%P%"=="0" set "ASKED=" & goto ACTION
if "%P%"=="" goto BUILD
if /i "%P%"=="A" call :SETALL 1 & goto PICK
if /i "%P%"=="N" call :SETALL 0 & goto PICK
call :TOGGLE "%P%"
goto PICK

:BUILD
set "EXCLUDES=Lync Groove"
set "COUNT=0"
for /l %%i in (1,1,10) do call :ADDEX %%i
if "%COUNT%"=="0" (
    echo.
    echo Please tick at least one app.
    pause
    goto PICK
)
> "%CFG%" echo %S1% %S2% %S3% %S4% %S5% %S6% %S7% %S8% %S9% %S10%
set "SAVED=%S1% %S2% %S3% %S4% %S5% %S6% %S7% %S8% %S9% %S10%"
goto SUMMARY

:SHOW
call set "V=%%S%~1%%"
call set "NM=%%N%~1%%"
if "%V%"=="1" (echo  [%~1] [X] %NM%) else (echo  [%~1] [ ] %NM%)
exit /b

:SHOWON
call set "V=%%%~2%~1%%"
call set "NM=%%N%~1%%"
if "%V%"=="1" echo     + %NM%
exit /b

:SETALL
for /l %%i in (1,1,10) do set "S%%i=%~1"
exit /b

:LOADSV
call set "S%~1=%%SV%~1%%"
exit /b

:TOGGLE
set "V="
call set "V=%%S%~1%%"
if not defined V exit /b
if "%V%"=="1" (set "S%~1=0") else (set "S%~1=1")
exit /b

:ADDEX
call set "V=%%S%~1%%"
call set "ID=%%I%~1%%"
if "%V%"=="1" set /a COUNT+=1 & exit /b
if "%ID%"=="OutlookForWindows" if not "%PRODUCT:~0,4%"=="O365" exit /b
set "EXCLUDES=%EXCLUDES% %ID%"
exit /b

:SUMMARY
cls
echo ==================================================
echo   READY - PLEASE CHECK BEFORE STARTING
echo ==================================================
echo.
echo   Office       : %PRODUCT%
echo   Architecture : %ARCH%-bit
echo   Language     : %LANG_ID%
echo   Folder       : %SRC%
echo.
if "%ACT%"=="1" echo   Action       : download the files, then install
if "%ACT%"=="2" echo   Action       : install from the folder
if "%ACT%"=="3" echo   Action       : download the files
if "%ACT%"=="3" goto SUMMARY_ASK
echo.
echo   Apps to install:
for /l %%i in (1,1,10) do call :SHOWON %%i S

:SUMMARY_ASK
echo.
echo  [Y] Start      [0] Back
echo.
set "GO="
set /p "GO=Option: "
if /i "%GO%"=="Y" goto GENERATE
goto ACTION

:GENERATE
if exist "%XML%" del "%XML%"
> "%XML%" echo ^<Configuration^>
>> "%XML%" echo   ^<Add SourcePath="%SRC%" OfficeClientEdition="%ARCH%" Channel="%CHANNEL%"^>
>> "%XML%" echo     ^<Product ID="%PRODUCT%"^>
>> "%XML%" echo       ^<Language ID="%LANG_ID%" /^>
if defined EXCLUDES for %%E in (%EXCLUDES%) do >> "%XML%" echo       ^<ExcludeApp ID="%%E" /^>
>> "%XML%" echo     ^</Product^>
>> "%XML%" echo   ^</Add^>
>> "%XML%" echo   ^<RemoveMSI /^>
>> "%XML%" echo   ^<Display Level="Full" AcceptEULA="TRUE" /^>
>> "%XML%" echo ^</Configuration^>

if "%ACT%"=="2" goto INSTALL

:DOWNLOAD
echo.
echo Downloading to: %SRC%
echo This can take a long time and shows no progress. Please wait.
echo Running: setup.exe /download "%XML%"
start /wait "" "%~dp0setup.exe" /download "%XML%"
if not exist "%SRC%\Office\Data" (
    echo.
    echo [ERROR] The download did not create the files. Check your internet connection.
    pause
    goto ACTION
)
echo Download finished.
if "%ACT%"=="3" goto DONE

:INSTALL
set "FOUND="
for /f "tokens=2,*" %%A in ('reg query "HKLM\SOFTWARE\Microsoft\Office\ClickToRun\Configuration" /v ProductReleaseIds 2^>nul ^| find "ProductReleaseIds"') do set "FOUND=%%B"
if not defined FOUND goto RUNINSTALL

echo.
echo An Office installation was found on this PC:
echo   %FOUND%
echo.
echo  [1] Remove it first, then install (recommended)
echo  [2] Keep it and install over it (unticked apps may be removed)
echo  [0] Cancel
echo.
set "O="
set /p "O=Option: "
if "%O%"=="1" goto REMOVEOLD
if "%O%"=="2" goto RUNINSTALL
goto ACTION

:REMOVEOLD
set "RXML=%~dp0remove_office.xml"
> "%RXML%" echo ^<Configuration^>
>> "%RXML%" echo   ^<Remove All="TRUE" /^>
>> "%RXML%" echo   ^<Display Level="Full" AcceptEULA="TRUE" /^>
>> "%RXML%" echo ^</Configuration^>
echo.
echo Removing the existing Office... Please wait.
echo Running: setup.exe /configure "%RXML%"
start /wait "" "%~dp0setup.exe" /configure "%RXML%"
del "%RXML%"
echo Removal finished. If the install below fails, restart the PC and use Install only.

:RUNINSTALL
echo.
echo Installing...
echo Running: setup.exe /configure "%XML%"
start /wait "" "%~dp0setup.exe" /configure "%XML%"

:KEEPASK
echo.
echo Installation finished.
echo Keep the offline folder for other PCs?
echo  [1] Yes, keep it
echo  [2] No, delete it now
echo.
set "K="
set /p "K=Option: "
if "%K%"=="2" (
    if exist "%SRC%" rmdir /s /q "%SRC%"
    echo Offline folder deleted.
)
goto DONE

:CLEAN
cls
echo ==================================================
echo   CLEAN UP - THESE FOLDERS WILL BE DELETED
echo ==================================================
echo.
set "CNT=0"
for /d %%D in ("%~dp0O365*_??bit" "%~dp0ProPlus*_??bit") do (
    echo   %%~nxD
    set /a CNT+=1
)
if "%CNT%"=="0" (
    echo   No offline folders found.
    echo.
    pause
    goto EDITION
)
echo.
set "CONFIRM="
set /p "CONFIRM=Type Y to delete, anything else cancels: "
if /i not "%CONFIRM%"=="Y" goto EDITION
for /d %%D in ("%~dp0O365*_??bit" "%~dp0ProPlus*_??bit") do rmdir /s /q "%%D"
del "%~dp0config_*.xml" 2>nul
if exist "%~dp0remove_office.xml" del "%~dp0remove_office.xml"
echo.
echo Deleted.
pause
goto EDITION

:DONE
if exist "%XML%" del "%XML%"
echo.
echo Done.
pause
goto EDITION
