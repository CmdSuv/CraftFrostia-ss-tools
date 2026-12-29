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
title Hollows Hunter - Yonetici CMD
echo ====================================================================
echo  HOLLOWS HUNTER HAZIR (Klasor: %CD%)
echo ====================================================================
echo  Sadece Minecraft (hizli)  : hollows_hunter64.exe /pname javaw.exe /shellc 1
echo  Sadece Minecraft (detayli): hollows_hunter64.exe /pname javaw.exe /shellc 3 /hooks
echo  javaw + java birlikte     : hollows_hunter64.exe /pname javaw.exe;java.exe /shellc 1 /hooks
echo  Tum bilgisayar            : hollows_hunter64.exe /shellc 1 /hooks
echo ====================================================================
echo.
cmd /k
