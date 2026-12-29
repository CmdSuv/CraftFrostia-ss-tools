# CraftFrostia SS Tools

[![Hemen İndir (Son Sürüm)](https://img.shields.io/badge/HEMEN_%C4%B0ND%C4%B0R-CraftFrostia--SS--Tools.zip_(Son_S%C3%BCr%C3%BCm)-38BDF8?style=for-the-badge)](https://github.com/CmdSuv/CraftFrostia-ss-tools/releases/latest/download/CraftFrostia-SS-Tools.zip)
![Lisans Koruması](https://img.shields.io/badge/L%C4%B0SANS-256--KEY_%2B_SHA--256_K%C4%B0L%C4%B0TL%C4%B0-0EA5E9?style=for-the-badge)

> **Tek tıkla otomatik indirme:** [CraftFrostia-SS-Tools.zip (Son Sürüm)](https://github.com/CmdSuv/CraftFrostia-ss-tools/releases/latest/download/CraftFrostia-SS-Tools.zip) · [Tüm Sürümler](https://github.com/CmdSuv/CraftFrostia-ss-tools/releases)
>
> **ÖNEMLİ:** Sağ üstteki **<> Code → Download ZIP** butonunu **kullanmayın** (yalnızca belge/betikleri indirir, araç `.exe` dosyaları eksik çıkar). Tam çalışan 27 araçlık paket için yukarıdaki açık mavi **HEMEN İNDİR** butonuna tıklayın.

**CraftFrostia** Minecraft sunucu yetkilileri için Omar Yiğitcan Mengü tarafından özel olarak hazırlanmış **kapsamlı Screenshare (SS) ve Adli Bilişim Kontrol Araçları, `CraftFrostia Menu.exe` ve Adım Adım Türkçe Rehber Paketi**.  
Tüm araçlar **`ZORUNLU_KONTROLLER` (`Z01`–`Z11`)** ve **`ZORUNLU_OLMAYAN_KONTROLLER` (`E01`–`E16`)** olarak iki net kategoriye ayrılmıştır; her aracın kendi klasöründe aracı ve adım adım **`REHBER.txt`** dosyası bulunur.

---

## Klasör Yapısı

```text
CraftFrostia-ss-tools/
├── CraftFrostia Menu.exe            # Açık mavi CraftFrostia temalı, 3D açılışlı, SHA-256 & lisans kilitli menü
├── ZORUNLU_KONTROLLER/              # Z01'den Z11'e zorunlu SS araçları (+ REHBER.txt)
│   ├── 01_Ocean_AntiCheat/
│   ├── 02_AnyDesk/
│   ├── 03_Everything/
│   ├── 04_Process_Hacker_2/
│   ├── 05_Hollows_Hunter/
│   ├── 06_BrowsingHistoryView/
│   ├── 07_BrowserDownloadsView/
│   ├── 08_USBDriveLog/
│   ├── 09_LastActivityView/
│   ├── 10_Journal_Tool/
│   └── 11_PrivaZer_Shellbag/
├── ZORUNLU_OLMAYAN_KONTROLLER/      # E01'den E16'ya ileri adli bilişim araçları (+ REHBER.txt)
│   ├── 01_WinPrefetchView/
│   ├── 02_Event_Viewer/
│   ├── 03_Timeline_Explorer/
│   ├── 04_AmcacheParser_ve_BAM/
│   ├── 05_RawCopy_ve_SrumECmd/
│   ├── 06_MFTECmd_MFT/
│   ├── 07_AppCompatCacheParser/
│   ├── 08_JLECmd/
│   ├── 09_VisualVM/
│   ├── 10_JDK_Mission_Control/
│   ├── 11_ProcessMonitor/
│   ├── 12_VMMap/
│   ├── 13_DriverView/
│   ├── 14_Autoruns/
│   ├── 15_Sigcheck/
│   └── 16_WinObj/
├── Cikti/                           # Amcache, SRUM, MFT, ShimCache ve Jump List CSV rapor klasörü
├── VirusTotal.url                   # SHA-256 / SHA-1 parmak izi doğrulama kısayolu
├── LISANS.txt                       # 256-Key & SHA-256 kilitli telif ve lisans bildirimi
└── README.md
```

---

## 3 Adımda Kullanım (Windows 10 / 11 x64)

1. Yukarıdaki **HEMEN İNDİR** butonuna tıklayıp `CraftFrostia-SS-Tools.zip` dosyasını indirin ve kısa, yazılabilir bir dizine tamamen çıkarın (örnek: `C:\CraftFrostia-SS`).
2. Ana klasörden **`CraftFrostia Menu.exe`** dosyasını açın — menü açılışta ve her araç başlatılmadan önce tüm 369 dosyanın ve lisans belgelerinin SHA-256 bütünlüğünü otomatik doğrular (`F5` yeniden doğrular, `Ctrl+F` arama yapar, kitap simgesi ilgili `REHBER.txt` dosyasını açar).
3. `Z01`–`Z11` zorunlu kontrolleri ve gerekirse `E01`–`E16` ek adli araçlarını tek tıkla çalıştırın (`E04`–`E08` CSV çıktıları otomatik olarak **`Cikti/`** klasörüne kaydedilir).

> **Gereksinimler & Notlar:**
> - **İzin & Sınır:** Her adım açık izin gerektirir; tek bulgu veya boş kayıt üzerinden ceza kararı vermeyin.
> - **Çalışma Zamanları:** `E04`–`E08` için `.NET 10 x64`, `E03 Timeline Explorer` için `.NET 10 Desktop x64`, `E09`/`E10` için `x64 JDK 21` önerilir. (`Z01`–`Z11`, `E01`, `E02`, `E11`–`E16` ek kurulum gerektirmez.)
> - **Lisans Bütünlük Kilidi:** `LISANS.txt` dosyası NTFS silme/yazma kilidi ve 256 haneli PBKDF2-HMAC-SHA256 yetkili anahtarıyla korunur. `LISANS.txt`, `README.md` veya herhangi bir `REHBER.txt` silinir ya da tek bir bayt dahi değiştirilirse `CraftFrostia Menu.exe` ve tüm `.bat`/`.ps1` başlatıcıları güvenlik gereği kilitlenir ve hiçbir aracı çalıştırmaz.
> - **Windows Defender Notu:** Adli bilişim ve RAM tarama araçları (`Process Hacker`, `RawCopy64`, `Hollows Hunter`, `NirSoft`) güvenlik yazılımları tarafından *HackTool / PUA* olarak uyarılabilir; paketin klasörünü dışlama listesine eklemeniz önerilir. (`CraftFrostia Menu.exe` Windows Defender taramasından 0 tehdit ile geçer.)

---

## Araç ve Rehber Listesi

| Kod | Rehber | Amaç |
|---|---|---|
| Z01 | [Ocean Anti-Cheat](ZORUNLU_KONTROLLER/01_Ocean_AntiCheat/REHBER.txt) | Ocean panelindeki izinli tarama oturumu |
| Z02 | [AnyDesk](ZORUNLU_KONTROLLER/02_AnyDesk/REHBER.txt) | Gerektiğinde onaylı uzaktan bağlantı |
| Z03 | [Everything](ZORUNLU_KONTROLLER/03_Everything/REHBER.txt) | Oyun dizininde hızlı dosya arama |
| Z04 | [Process Hacker 2](ZORUNLU_KONTROLLER/04_Process_Hacker_2/REHBER.txt) | Oyun süreci ve yüklü modüller |
| Z05 | [Hollows Hunter](ZORUNLU_KONTROLLER/05_Hollows_Hunter/REHBER.txt) | Bellek anomalisi incelemesi |
| Z06 | [BrowsingHistoryView](ZORUNLU_KONTROLLER/06_BrowsingHistoryView/REHBER.txt) | İlgili site ve zaman aralığı |
| Z07 | [BrowserDownloadsView](ZORUNLU_KONTROLLER/07_BrowserDownloadsView/REHBER.txt) | İlgili dosyanın indirme kaydı |
| Z08 | [USBDriveLog](ZORUNLU_KONTROLLER/08_USBDriveLog/REHBER.txt) | USB depolama bağlantı saatleri |
| Z09 | [LastActivityView](ZORUNLU_KONTROLLER/09_LastActivityView/REHBER.txt) | Olay zaman çizelgesi |
| Z10 | [Journal Tool](ZORUNLU_KONTROLLER/10_Journal_Tool/REHBER.txt) | NTFS dosya değişiklikleri |
| Z11 | [PrivaZer Shellbag Analyzer](ZORUNLU_KONTROLLER/11_PrivaZer_Shellbag/REHBER.txt) | Klasör geçmişi • yalnızca Analyze |
| E01 | [WinPrefetchView](ZORUNLU_OLMAYAN_KONTROLLER/01_WinPrefetchView/REHBER.txt) | Prefetch çalıştırma kayıtları |
| E02 | [Event Viewer](ZORUNLU_OLMAYAN_KONTROLLER/02_Event_Viewer/REHBER.txt) | Windows olay günlükleri |
| E03 | [Timeline Explorer](ZORUNLU_OLMAYAN_KONTROLLER/03_Timeline_Explorer/REHBER.txt) | CSV adli rapor görüntüleme |
| E04 | [AmcacheParser ve BAM](ZORUNLU_OLMAYAN_KONTROLLER/04_AmcacheParser_ve_BAM/REHBER.txt) | Uygulama kimliği ve BAM kayıtları |
| E05 | [RawCopy64 ve SrumECmd](ZORUNLU_OLMAYAN_KONTROLLER/05_RawCopy_ve_SrumECmd/REHBER.txt) | Uygulama kaynak ve ağ kullanımı |
| E06 | [MFTECmd](ZORUNLU_OLMAYAN_KONTROLLER/06_MFTECmd_MFT/REHBER.txt) | NTFS dosya tablosu (`$MFT`) |
| E07 | [AppCompatCacheParser](ZORUNLU_OLMAYAN_KONTROLLER/07_AppCompatCacheParser/REHBER.txt) | ShimCache kayıtları |
| E08 | [JLECmd](ZORUNLU_OLMAYAN_KONTROLLER/08_JLECmd/REHBER.txt) | Jump List kayıt incelemesi |
| E09 | [VisualVM](ZORUNLU_OLMAYAN_KONTROLLER/09_VisualVM/REHBER.txt) | Canlı Java oturumu incelemesi |
| E10 | [JDK Mission Control](ZORUNLU_OLMAYAN_KONTROLLER/10_JDK_Mission_Control/REHBER.txt) | Java Flight Recorder kayıtları |
| E11 | [Process Monitor](ZORUNLU_OLMAYAN_KONTROLLER/11_ProcessMonitor/REHBER.txt) | İzinli kısa olay kaydı |
| E12 | [VMMap](ZORUNLU_OLMAYAN_KONTROLLER/12_VMMap/REHBER.txt) | Süreç bellek haritası |
| E13 | [DriverView](ZORUNLU_OLMAYAN_KONTROLLER/13_DriverView/REHBER.txt) | Yüklü sürücüler |
| E14 | [Autoruns](ZORUNLU_OLMAYAN_KONTROLLER/14_Autoruns/REHBER.txt) | Başlangıç girdileri |
| E15 | [Sigcheck](ZORUNLU_OLMAYAN_KONTROLLER/15_Sigcheck/REHBER.txt) | Dosya imzası ve özet doğrulama |
| E16 | [WinObj](ZORUNLU_OLMAYAN_KONTROLLER/16_WinObj/REHBER.txt) | Windows nesne adları |

---

## Lisans ve Telif Hakkı (Çıkarılamaz · Kopyalanamaz · Değiştirilemez)

**Telif Hakkı (c) 2026 Omar Yiğitcan Mengü** — *CraftFrostia için özel olarak hazırlanmıştır.*

- **Kullanılabilir:** Yalnızca kişisel kullanım ve yetkili **CraftFrostia** sunucu kontrolleri içindir.
- **Değiştirilemez:** İçerik değiştirilemez, düzenlenemez, türev çalışma oluşturulamaz ve yazar/telif sahibi yerine başka bir ad yazılamaz.
- **Kopyalanamaz & Satılamaz:** İzinsiz kopyalanamaz, başka sunuculara aktarılamaz, ticari amaçla kullanılamaz ve satılamaz.
- **Lisans Çıkarılamaz (256-Key & SHA-256 Kilitli):** [LISANS.txt](LISANS.txt), [README.md](README.md) ve tüm `REHBER.txt` dosyalarındaki lisans bildirimi hiçbir koşulda çıkarılamaz, kopyalanamaz ve değiştirilemez; bütünlükleri `CraftFrostia Menu.exe` ve tüm başlatıcılar tarafından fail-closed olarak zorunlu doğrulanır.
- *Üçüncü taraf yazılımlar kendi orijinal geliştiricilerinin lisanslarına tabidir ([Microsoft Sysinternals dağıtım koşulları](https://learn.microsoft.com/en-us/sysinternals/license-faq)).*
