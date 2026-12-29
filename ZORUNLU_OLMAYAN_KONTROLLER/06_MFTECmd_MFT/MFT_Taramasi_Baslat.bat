@echo off
REM CF_LICENSE_SHA256_LOCK
set "CF_LIC=%~dp0..\..\LISANS.txt"
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -Command "if (!(Test-Path -LiteralPath $env:CF_LIC -PathType Leaf) -or ((Get-FileHash -LiteralPath $env:CF_LIC -Algorithm SHA256).Hash.ToLowerInvariant() -ne '199757c8f78ba120362e9b24363955c0c2eb5227d46fec80262c926b176384a9')) { exit 91 }"
if errorlevel 1 (
    echo [HATA] LISANS.txt bulunamadi veya degistirilmis. Lisans cikarilamaz ve degistirilemez.
    pause
    exit /b 91
)
net session >nul 2>&1
if %errorlevel% neq 0 (
    set "CF_ELEV=%~f0"
    "%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -Command "Start-Process -FilePath $env:CF_ELEV -Verb RunAs"
    exit /b
)
cd /d "%~dp0"
for %%I in ("%~dp0..\..\Cikti") do set "OUT=%%~fI"
if not exist "%OUT%" mkdir "%OUT%"
title MFTECmd ($MFT) Taramasi - CraftFrostia SS Tools
echo C:\$MFT analiz ediliyor (15-40 saniye surebilir, bekleyin)...
"%~dp0bin\MFTECmd.exe" -f "C:\$MFT" --csv "%OUT%" --csvf mft_rapor.csv
if %errorlevel% neq 0 (
    echo.
    echo [HATA] MFTECmd basarisiz oldu ^(.NET 10 x64 eksik veya erisim reddedildi^).
    pause
    exit /b 1
)
echo.
echo ====================================================================
echo TAMAMLANDI! Rapor: %OUT%\mft_rapor.csv
echo TimelineExplorer ile ac -^> InUse=False, Extension=.exe / .jar / .dll
echo ====================================================================
pause
