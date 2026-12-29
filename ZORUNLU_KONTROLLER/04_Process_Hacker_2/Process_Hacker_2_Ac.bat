@echo off
REM CF_LICENSE_SHA256_LOCK
set "CF_LIC=%~dp0..\..\LISANS.txt"
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -Command "if (!(Test-Path -LiteralPath $env:CF_LIC -PathType Leaf) -or ((Get-FileHash -LiteralPath $env:CF_LIC -Algorithm SHA256).Hash.ToLowerInvariant() -ne '199757c8f78ba120362e9b24363955c0c2eb5227d46fec80262c926b176384a9')) { exit 91 }"
if errorlevel 1 (
    echo [HATA] LISANS.txt bulunamadi veya degistirilmis. Lisans cikarilamaz ve degistirilemez.
    pause
    exit /b 91
)
set "EXE=%~dp0bin\x64\ProcessHacker.exe"
if not exist "%EXE%" (
    echo ProcessHacker.exe bulunamadi: %EXE%
    pause
    exit /b 1
)
set "CF_ELEV=%EXE%"
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -Command "Start-Process -FilePath $env:CF_ELEV -Verb RunAs"
