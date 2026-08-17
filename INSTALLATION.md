# 📥 Installation Guide

Panduan lengkap cara install **Line Tweaks Professional Optimizado** dari GitHub.

---

## 🌐 Metode 1: Download ZIP dari GitHub (Recommended untuk Pemula)

### Langkah 1: Buka Repository GitHub
```
https://github.com/maxtweaks/line-tweaks
```

### Langkah 2: Klik Tombol "Code"
Akan muncul dropdown menu, pilih **"Download ZIP"**

### Langkah 3: Extract File
1. Buka folder Downloads
2. Klik kanan file `line-tweaks-main.zip`
3. Pilih **"Extract All"**
4. Pilih folder tujuan (rekomendasi: `C:\Tools\line-tweaks`)

### Langkah 4: Buka PowerShell di Folder Tersebut
```
Windows 10/11:
- Buka folder
- Shift + Klik kanan di kosong area
- Pilih "Open PowerShell window here (Admin)"
```

### Langkah 5: Jalankan Script
```powershell
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope CurrentUser -Force
.\LineTweaks-Professional-Optimizado.ps1
```

---

## 💾 Metode 2: Git Clone (Recommended untuk Developer)

### Prasyarat
Pastikan **Git** sudah terinstall:
```bash
git --version
```

Jika belum ada, download dari: https://git-scm.com/download/win

### Langkah 1: Buka Command Prompt/PowerShell

Tekan `Win + R`, ketik:
```
cmd
```
atau
```
powershell
```

### Langkah 2: Clone Repository

```bash
cd C:\Tools
git clone https://github.com/maxtweaks/line-tweaks.git
cd line-tweaks
```

### Langkah 3: Jalankan Script

Buka PowerShell Admin dan jalankan:

```powershell
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope CurrentUser -Force
.\LineTweaks-Professional-Optimizado.ps1
```

### Update Kedepannya

```bash
cd C:\Tools\line-tweaks
git pull origin main
```

---

## 🖥️ Metode 3: Direct PowerShell Command

Jalankan satu command ini di PowerShell Admin:

```powershell
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope CurrentUser -Force; `
$DownloadPath = "$env:USERPROFILE\Downloads\LineTweaks.ps1"; `
Invoke-WebRequest -Uri "https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1" -OutFile $DownloadPath; `
& $DownloadPath
```

---

## 🎯 Metode 4: Setup dengan Windows Terminal

Windows Terminal adalah aplikasi modern untuk PowerShell di Windows 11.

### Install Windows Terminal (jika belum ada)
```powershell
# Via Microsoft Store atau:
winget install Microsoft.WindowsTerminal
```

### Jalankan Script
```powershell
cd $env:USERPROFILE\Downloads
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope CurrentUser -Force
.\LineTweaks-Professional-Optimizado.ps1
```

---

## 📂 Struktur Folder GitHub

```
line-tweaks/
│
├── LineTweaks-Professional-Optimizado.ps1    # 👈 File utama (jalankan ini)
├── README.md                                  # Dokumentasi lengkap
├── QUICKSTART.md                              # Panduan cepat
├── INSTALLATION.md                            # File ini
├── LICENSE                                    # MIT License
├── .gitignore                                 # Git config
│
└── docs/                                      (opsional)
    ├── FEATURES.md
    ├── TROUBLESHOOTING.md
    └── ADVANCED.md
```

---

## ✅ Verifikasi Instalasi

### Check PowerShell Version
```powershell
$PSVersionTable.PSVersion
```
**Output harus v5.0 atau lebih tinggi**

### Check Administrator Status
```powershell
[bool](([System.Security.Principal.WindowsIdentity]::GetCurrent()).groups -match "S-1-5-32-544")
```
**Output harus True**

### Check Script Integrity
```powershell
Get-FileHash .\LineTweaks-Professional-Optimizado.ps1 -Algorithm SHA256
```

---

## 🚀 Troubleshooting Instalasi

### Error: "File not found"

**Solusi:**
1. Pastikan Anda di folder yang benar:
   ```powershell
   Get-Location
   ```

2. List file di folder:
   ```powershell
   Get-ChildItem
   ```

3. Pastikan file `.ps1` ada di folder tersebut

### Error: "ExecutionPolicy"

Jika mendapat error tentang execution policy:

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser -Force
```

atau untuk sesi saja:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File ".\LineTweaks-Professional-Optimizado.ps1"
```

### Error: "Access Denied"

**Solusi:**
- Tutup PowerShell
- Klik kanan PowerShell
- Pilih "Run as Administrator"
- Jalankan ulang command

### Script Tidak Berjalan

**Debug:**
```powershell
# Check apakah script bisa dijalankan
Test-Path .\LineTweaks-Professional-Optimizado.ps1

# Jalankan dengan verbose output
.\LineTweaks-Professional-Optimizado.ps1 -Verbose
```

---

## 🔄 Update/Upgrade

### Jika Menggunakan Git Clone:

```powershell
cd C:\Tools\line-tweaks
git status
git pull origin main
```

### Jika Menggunakan Download Manual:

1. Delete file lama
2. Download file terbaru dari GitHub
3. Extract/simpan di folder yang sama

### Check Versi Saat Ini:

Lihat di banner saat script berjalan:
```
Line Tweaks Professional Optimizado v1.0
```

---

## 🛡️ Verifikasi Keamanan

### Scan untuk Malware

Sebelum menjalankan, scan file dengan Windows Defender:

```powershell
# Via PowerShell
Add-MpPreference -ExclusionPath "C:\Tools\line-tweaks" -Force
```

### Check Digital Signature

```powershell
Get-AuthenticodeSignature .\LineTweaks-Professional-Optimizado.ps1
```

### Read Script Sebelum Jalankan

```powershell
# View script content
Get-Content .\LineTweaks-Professional-Optimizado.ps1 | less
```

---

## 📦 Persyaratan Sistem

| Komponen | Minimum | Recommended |
|----------|---------|-------------|
| **OS** | Windows 10 v1909 | Windows 11 |
| **RAM** | 4 GB | 8 GB |
| **Storage** | 10 GB | 20 GB |
| **PowerShell** | 5.0 | 7.0+ |
| **Admin Rights** | Required | Required |

---

## 🎯 Next Steps

Setelah instalasi berhasil:

1. ✅ **Baca README.md** untuk dokumentasi lengkap
2. ✅ **Baca QUICKSTART.md** untuk panduan cepat
3. ✅ **Buat Restore Point** sebelum jalankan
4. ✅ **Jalankan Script** dan pilih optimasi
5. ✅ **Restart Computer** untuk hasil maksimal

---

## 📞 Support & Help

| Channel | Link |
|---------|------|
| **GitHub Issues** | https://github.com/maxtweaks/line-tweaks/issues |
| **GitHub Discussions** | https://github.com/maxtweaks/line-tweaks/discussions |
| **Email** | support@maxtweaks.com |
| **Twitter** | @maxtweaks |

---

## 🌟 Common Issues & Solutions

### Optimization Tidak Berjalan Sempurna?
- Pastikan **UAC (User Account Control)** aktif
- Jalankan **PowerShell as Administrator**
- **Restart computer** setelah optimasi

### Perlu Undo?
```powershell
# Buka System Restore
rstrui.exe
```

### Mau Update Credentials?
Edit bagian di script:
```powershell
$ValidUsername = "username_baru"
$ValidPassword = "password_baru"
```

---

## ✨ Tips Instalasi

✅ **Do's:**
- Download dari official GitHub
- Buat Restore Point dulu
- Baca semua warning
- Restart setelah selesai

❌ **Don'ts:**
- Jangan download dari situs tidak resmi
- Jangan skip verifikasi keamanan
- Jangan tutup script saat running
- Jangan lupa backup data penting

---

**🎉 Installation Complete! Enjoy the Speed!**

```
╔════════════════════════════════════════════╗
║   Ready to Optimize Your System! ⚡        ║
║   Follow QUICKSTART.md untuk memulai       ║
╚════════════════════════════════════════════╝
```
