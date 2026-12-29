param([switch]$Kontrol)
# CF_LICENSE_SHA256_LOCK
$_cfLic = Join-Path (Split-Path -Parent (Split-Path -Parent $PSScriptRoot)) 'LISANS.txt'
if (!(Test-Path -LiteralPath $_cfLic -PathType Leaf) -or ((Get-FileHash -LiteralPath $_cfLic -Algorithm SHA256).Hash.ToLowerInvariant() -ne '199757c8f78ba120362e9b24363955c0c2eb5227d46fec80262c926b176384a9')) {
    Write-Host 'HATA: LISANS.txt bulunamadi veya degistirilmis. Lisans cikarilamaz ve degistirilemez.' -ForegroundColor Red; exit 91
}
$ErrorActionPreference='Stop'
$exe=Join-Path $PSScriptRoot 'bin\TimelineExplorer\TimelineExplorer.exe'
if ((Get-FileHash -LiteralPath $exe).Hash -ne 'f64ffa9a4e9f0eb2be486d0f8aee93adeb12d0912ee2f4846b03c0616e2e9fba') {throw 'Timeline Explorer dosyası değişmiş.'}
$sig=Get-AuthenticodeSignature -LiteralPath $exe
if ($sig.Status -ne 'Valid' -or $sig.SignerCertificate.GetNameInfo([Security.Cryptography.X509Certificates.X509NameType]::SimpleName,$false) -ne 'ZimTech LLC') {throw 'ZimTech imzası doğrulanamadı.'}
if (!(Test-Path "$env:ProgramFiles\dotnet\shared\Microsoft.WindowsDesktop.App\10.*")) {throw '.NET 10 Desktop Runtime x64 gerekli. REHBER.txt dosyasını okuyun.'}
if ($Kontrol) {Write-Host 'E03 doğrulandı'; exit 0}
Start-Process -FilePath $exe -WorkingDirectory (Split-Path -Parent $exe)
