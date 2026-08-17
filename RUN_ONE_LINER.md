# 🚀 One-Liner Copy-Paste Commands

**Line Tweaks Professional Optimizado - Christitus Style**

Run langsung di PowerShell Admin tanpa download file manual!

---

## 📋 Metode 1: Official GitHub (Recommended)

### Setelah upload ke GitHub, gunakan command ini:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-WebRequest -Uri 'https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1' -OutFile $env:TEMP\LineTweaks.ps1; & $env:TEMP\LineTweaks.ps1"
```

---

## 🎯 Metode 2: Single Command (Super Simple)

**Copy & paste ini langsung ke PowerShell Admin:**

```powershell
iex (New-Object Net.WebClient).DownloadString('https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1')
```

---

## ⚡ Metode 3: Shortest Version

```powershell
iex(New-Object Net.WebClient).DownloadString('https://raw.githubusercontent.com/maxtweaks/line-tweaks/raw/main/LineTweaks-Professional-Optimizado.ps1')
```

---

## 🔧 Metode 4: Dengan Admin Check & Execution Policy Fix

```powershell
if (-NOT ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) { Write-Host "Jalankan sebagai Admin!" -ForegroundColor Red; exit } else { Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process -Force; iex (New-Object Net.WebClient).DownloadString('https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1') }
```

---

## 📱 Metode 5: Untuk Dibagikan di Social Media

Buat versi yang lebih readable:

```
Open PowerShell Admin dan copy-paste:

powershell -NoP -W Hidden -C "iex(New-Object Net.WebClient).DownloadString('https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1')"
```

---

## 🌐 Metode 6: Dengan GitHub Raw Content

```powershell
$ScriptUrl = "https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1"
$ScriptPath = "$env:TEMP\LineTweaks.ps1"
Invoke-WebRequest -Uri $ScriptUrl -OutFile $ScriptPath
& $ScriptPath
Remove-Item $ScriptPath -Force
```

---

## 💡 Penjelasan Command

| Component | Fungsi |
|-----------|--------|
| `iex` | Invoke-Expression (jalankan code langsung) |
| `New-Object Net.WebClient` | Download dari internet |
| `.DownloadString()` | Ambil isi file sebagai string |
| `'https://raw.githubusercontent.com...'` | Link ke file di GitHub |
| `-NoProfile` | Tidak load profile script |
| `-ExecutionPolicy Bypass` | Bypass PowerShell security |
| `$env:TEMP` | Folder temporary Windows |

---

## 🎬 How to Use (User Perspective)

### Langkah User:

```
1. Buka PowerShell sebagai Administrator
   (Win + X → PowerShell Admin)

2. Copy command satu baris di bawah ini:
   
   iex (New-Object Net.WebClient).DownloadString('https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1')

3. Paste ke PowerShell

4. Tekan ENTER

5. Script langsung berjalan!
```

---

## 📺 Video Tutorial Instruction

Buat ini di description YouTube/TikTok:

```
⚡ One-Liner Copy-Paste Command:

Open PowerShell Admin (Win + X) and paste:
powershell -NoP -W Hidden -C "iex(New-Object Net.WebClient).DownloadString('https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1')"

Or simpler:
iex(New-Object Net.WebClient).DownloadString('https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1')

Username: max
Password: maxtweaks
Select: A (Run All)

Don't forget to RESTART!

⚠️ Make a restore point first!
```

---

## 🔐 Security Note

Untuk user yang khawatir security, kasih instruksi:

```powershell
# 1. Preview script dulu
$url = 'https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1'
$script = (New-Object Net.WebClient).DownloadString($url)
$script | Out-File C:\script_preview.ps1

# 2. Buka file dengan notepad dan review
notepad C:\script_preview.ps1

# 3. Kalau aman, jalankan:
iex $script
```

---

## 🌟 Versi Paling Simple untuk Marketing

```powershell
iex(New-Object Net.WebClient).DownloadString('https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1')
```

**Kasih instruksi singkat:**
```
1. Win + X → PowerShell Admin
2. Copy-paste command di atas
3. Tekan ENTER
4. Login: max / maxtweaks
5. Select A
6. Restart
```

---

## 📲 QR Code Friendly Version

Untuk QR code yang panjang, singkat jadi:

```
Short URL:
https://tinyurl.com/linetweak
(atau bit.ly, short.link, etc)

Command:
iex(New-Object Net.WebClient).DownloadString('[SHORT_URL]')
```

---

## 🎯 Recommended Commands by Use Case

### **For YouTube Description:**
```
powershell -NoP -W Hidden -C "iex(New-Object Net.WebClient).DownloadString('https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1')"
```

### **For Social Media Posts:**
```
iex(New-Object Net.WebClient).DownloadString('https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1')
```

### **For Discord Server:**
```powershell
# Line Tweaks - Copy & Paste:
iex(New-Object Net.WebClient).DownloadString('https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1')
```

### **For Reddit/Forums:**
```
Open PowerShell Admin and paste:

iex(New-Object Net.WebClient).DownloadString('https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1')
```

---

## 🚀 Complete Setup Command (Copy Everything)

User bisa copy satu command panjang ini:

```powershell
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process -Force; iex(New-Object Net.WebClient).DownloadString('https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1')
```

---

## ⚠️ GitHub Setup Required

Sebelum command bisa digunakan, upload file ke GitHub dengan struktur:

```
https://github.com/USERNAME/line-tweaks/
├── LineTweaks-Professional-Optimizado.ps1
├── README.md
└── LICENSE
```

Kemudian gunakan URL:
```
https://raw.githubusercontent.com/USERNAME/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1
```

---

## 🎬 Step-by-Step untuk User

**Versi yang paling user-friendly:**

```
🚀 LINE TWEAKS - QUICK START

1. Klik Windows + X
2. Pilih "PowerShell (Admin)"
3. Copy-paste command ini:

iex(New-Object Net.WebClient).DownloadString('https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1')

4. Tekan ENTER
5. Tunggu sampai login prompt
6. Username: max
7. Password: maxtweaks
8. Pilih: A
9. Confirm: Yes
10. Restart computer

Done! ✅
```

---

## 🔄 Alternative Download Methods

Jika GitHub blocks:

### Method A: Raw.Githubusercontent (Default)
```powershell
iex(New-Object Net.WebClient).DownloadString('https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1')
```

### Method B: Jsdelivr CDN
```powershell
iex(New-Object Net.WebClient).DownloadString('https://cdn.jsdelivr.net/gh/maxtweaks/line-tweaks@main/LineTweaks-Professional-Optimizado.ps1')
```

### Method C: GitHub Pages (jika setup)
```powershell
iex(New-Object Net.WebClient).DownloadString('https://maxtweaks.github.io/line-tweaks/LineTweaks-Professional-Optimizado.ps1')
```

---

## 📊 Command Comparison

| Method | Pros | Cons | Best For |
|--------|------|------|----------|
| `iex()` | Super short | Needs .DownloadString | Social media |
| `Invoke-WebRequest` | More secure | Longer | Beginners |
| `wget`/`curl` | Standard | Not PowerShell | Linux users |
| Direct file | Most secure | Manual download | Tech users |

---

## 🎯 Marketing Copy Examples

### **Tagline 1:**
```
"Copy 1 Command, Optimize Your PC in 5 Minutes"
```

### **Tagline 2:**
```
"Windows Tweaks Made Easy - Single Copy-Paste"
```

### **Tagline 3:**
```
"Professional Optimization - No Files to Download"
```

---

## 📝 Commands Ready to Copy (Sorted by Simplicity)

### Level 1 - Simplest (Copy This!)
```powershell
iex(New-Object Net.WebClient).DownloadString('https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1')
```

### Level 2 - With Execution Policy
```powershell
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process -Force; iex(New-Object Net.WebClient).DownloadString('https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1')
```

### Level 3 - With Admin Check
```powershell
if (-NOT ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) { Write-Host "❌ Run as Administrator!" -ForegroundColor Red; exit } else { Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process -Force; iex(New-Object Net.WebClient).DownloadString('https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1') }
```

### Level 4 - With Temp File (Most Secure)
```powershell
$url='https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1'; $file="$env:TEMP\LineTweaks.ps1"; (New-Object Net.WebClient).DownloadFile($url,$file); & $file; Remove-Item $file -Force
```

---

## 🌟 Final Recommendation

**Gunakan ini untuk di-share:**

```powershell
iex(New-Object Net.WebClient).DownloadString('https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1')
```

**Instruksi:**
```
1. Win + X → PowerShell Admin
2. Paste command
3. Press ENTER
4. Login: max / maxtweaks
5. Select: A
6. Restart
```

---

**✨ Now it's TRUE Christitus style - Copy & Paste friendly!**

```
╔════════════════════════════════════════════╗
║   Copy. Paste. Optimize. Restart.         ║
║         That's all you need!              ║
╚════════════════════════════════════════════╝
```
