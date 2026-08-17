# 🎯 3 Cara Menjalankan Line Tweaks - Pilih Gaya Anda!

**Choose your preferred method**

---

## 📊 Comparison Table

| Aspect | Method 1 (Copy-Paste) | Method 2 (Manual Download) | Method 3 (Git Clone) |
|--------|:---:|:---:|:---:|
| **Difficulty** | ⭐ Super Easy | ⭐⭐ Easy | ⭐⭐⭐ Medium |
| **Time Required** | 30 seconds | 2 minutes | 3 minutes |
| **Files Downloaded** | Automatic | Manual | Git repo |
| **Best For** | YouTubers, Quick setup | Beginners | Developers |
| **Requires Git?** | ❌ No | ❌ No | ✅ Yes |
| **Can Update Later?** | ❌ No | ✅ Yes | ✅ Yes (git pull) |

---

# ⭐ METHOD 1: COPY-PASTE ONE-LINER (CHRISTITUS STYLE)

**Fastest & Easiest Method - Copy & Go!**

```
⏱️  Time: 30 seconds
👨‍💻 Difficulty: Super Easy (Beginner Friendly)
📱 Best For: YouTube Description, Social Media
```

## Steps:

### 1️⃣ Open PowerShell Admin
```
Win + X → PowerShell Admin
OR
Start Menu → Search "powershell" → Right-click → Run as Admin
```

### 2️⃣ Copy This One-Liner Command
```powershell
iex(New-Object Net.WebClient).DownloadString('https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1')
```

### 3️⃣ Paste & Press ENTER
```
Right-click → Paste
Or: Ctrl + V
Or: Shift + Insert
Then: ENTER
```

### 4️⃣ Login When Prompted
```
Username: max
Password: maxtweaks
```

### 5️⃣ Select Optimization
```
Select: A (for Run All)
Or: 1-10 for individual
```

### 6️⃣ Confirm & Restart
```
Confirm: Yes
Restart: Restart-Computer
```

---

## ✅ Advantages:
- ✅ Super fast
- ✅ No file download needed
- ✅ Always latest version
- ✅ Perfect for sharing link
- ✅ Newbie friendly

## ❌ Disadvantages:
- ❌ Needs internet connection
- ❌ Can't run offline
- ❌ Longer command to type
- ❌ GitHub might be blocked in some regions

---

## 🎬 Example Output:

```
PS C:\Users\YourName> iex(New-Object Net.WebClient).DownloadString('https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1')

╔════════════════════════════════════════════════════════════════╗
║     Line Tweaks Professional Optimizado v1.0                  ║
║     Windows Performance Optimization Suite                    ║
╚════════════════════════════════════════════════════════════════╝

🔐 Authentication Required
━━━━━━━━━━━━━━━━━━━━━━━━━━━━
📧 Username: max
🔑 Password: ••••••••
✅ Authentication Successful!

🎯 Optimization Options
━━━━━━━━━━━━━━━━━━━━━━
1. 🧹 Disable Background Apps
2. 💾 Reduce RAM Usage
...
```

---

# ⭐⭐ METHOD 2: MANUAL DOWNLOAD (MOST BEGINNER-FRIENDLY)

**Download file dulu, terus jalankan**

```
⏱️  Time: 2 minutes
👨‍💻 Difficulty: Easy (Very Beginner Friendly)
📱 Best For: Absolute Beginners, Tech Support
```

## Steps:

### 1️⃣ Download File from GitHub
```
1. Go to: https://github.com/maxtweaks/line-tweaks
2. Klik tombol "Code" (hijau)
3. Pilih "Download ZIP"
4. Tunggu download selesai (hanya 18KB)
```

### 2️⃣ Extract File
```
1. Buka Downloads folder
2. Klik kanan file ZIP
3. Pilih "Extract All"
4. Pilih folder tujuan (Desktop recommended)
```

### 3️⃣ Buka PowerShell di Folder
```
1. Buka folder Extract
2. Shift + Klik kanan di kosong area
3. Pilih "Open PowerShell window here (Admin)"
4. Klik Yes saat diminta UAC
```

### 4️⃣ Run Script
```powershell
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope CurrentUser -Force
.\LineTweaks-Professional-Optimizado.ps1
```

### 5️⃣ Login & Optimize
```
Username: max
Password: maxtweaks
Select: A
```

---

## ✅ Advantages:
- ✅ Most visual & step-by-step
- ✅ Can read script before running
- ✅ Can run offline
- ✅ File saved locally
- ✅ Easiest for absolute beginners
- ✅ Can share file ke teman

## ❌ Disadvantages:
- ❌ Perlu download manual
- ❌ Lebih banyak langkah
- ❌ Bisa kedaluwarsa (outdated)
- ❌ Tidak otomatis update

---

## 📁 Folder Structure After Extract:

```
line-tweaks-main/
├── LineTweaks-Professional-Optimizado.ps1  ← Jalankan ini!
├── README.md
├── QUICKSTART.md
├── INSTALLATION.md
├── COMMANDS.md
├── CHANGELOG.md
├── LICENSE
└── .gitignore
```

---

## 🎬 Complete Command for Method 2:

**Copy & paste semua ini sekalian:**

```powershell
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope CurrentUser -Force; `
.\LineTweaks-Professional-Optimizado.ps1
```

---

# ⭐⭐⭐ METHOD 3: GIT CLONE (DEVELOPER FRIENDLY)

**Clone repo, easy to update later**

```
⏱️  Time: 3 minutes
👨‍💻 Difficulty: Medium (Developers)
📱 Best For: Developers, Version Control Users
```

## Pre-Requisite:
```
Git installed: https://git-scm.com/download/win
Verify: Open PowerShell → Type: git --version
```

## Steps:

### 1️⃣ Buka PowerShell atau Command Prompt

```powershell
# PowerShell:
Win + X → PowerShell (Admin)

# Command Prompt:
Win + R → cmd → Ctrl + Shift + Enter
```

### 2️⃣ Navigate ke Folder Project
```powershell
# Contoh ke C:\Tools
cd C:\Tools
```

### 3️⃣ Clone Repository
```bash
git clone https://github.com/maxtweaks/line-tweaks.git
cd line-tweaks
```

### 4️⃣ Run Script
```powershell
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope CurrentUser -Force
.\LineTweaks-Professional-Optimizado.ps1
```

### 5️⃣ Update Later (Easy!)
```bash
# Kapanpun ada update, cukup:
cd C:\Tools\line-tweaks
git pull
```

---

## ✅ Advantages:
- ✅ Full version control
- ✅ Easy to update (git pull)
- ✅ Can track changes
- ✅ Professional workflow
- ✅ Dapat contribute kembali

## ❌ Disadvantages:
- ❌ Perlu install Git
- ❌ Lebih kompleks
- ❌ Untuk developers only
- ❌ Command line needed

---

## 🎯 Update Later dengan Git:

```bash
# Navigate ke folder
cd C:\Tools\line-tweaks

# Cek apakah ada update
git status

# Download latest version
git pull origin main

# Run script
.\LineTweaks-Professional-Optimizado.ps1
```

---

## 📝 Git Commands Reference:

```bash
# Initial setup (one time)
git init
git remote add origin https://github.com/USERNAME/line-tweaks.git

# After changes
git add .
git commit -m "Your message"
git push origin main

# Get latest version
git pull

# Check status
git status

# View history
git log
```

---

# 🎯 QUICK DECISION TREE

```
Apakah Anda seorang Developer?
│
├─ YES → Gunakan METHOD 3 (Git Clone)
│        (Lebih fleksibel, bisa track changes)
│
└─ NO → Apakah ingin super cepat?
        │
        ├─ YES → Gunakan METHOD 1 (Copy-Paste One-Liner)
        │        (Tercepat, tinggal paste!)
        │
        └─ NO → Gunakan METHOD 2 (Manual Download)
                (Paling mudah dipahami, bisa baca file dulu)
```

---

# 📊 WHEN TO USE WHICH METHOD

## Use METHOD 1 (One-Liner) When:
```
✅ Sharing di YouTube description
✅ Creating tutorial video
✅ Sharing di social media (TikTok, Instagram)
✅ Quick optimization before gaming
✅ Want fastest setup
✅ Internet connection stable
```

## Use METHOD 2 (Manual Download) When:
```
✅ First time running script
✅ Want to inspect code before running
✅ Prefer visual, click-based setup
✅ Want file saved locally
✅ Learning PowerShell
✅ Need to run offline later
```

## Use METHOD 3 (Git Clone) When:
```
✅ Developer/programmer background
✅ Want version control
✅ Plan to contribute improvements
✅ Need to track changes
✅ Want easy updates (git pull)
✅ Professional workflow needed
```

---

# 🚀 COMPARISON: WHICH IS FASTER?

### METHOD 1: One-Liner (30 seconds)
```
1. Win + X (1 sec)
2. PowerShell Admin (2 sec)
3. Copy command (3 sec)
4. Paste (1 sec)
5. ENTER (1 sec)
6. Script downloads & runs (22 sec)
TOTAL: ~30 seconds
```

### METHOD 2: Manual Download (2 minutes)
```
1. Go to GitHub (20 sec)
2. Click Download (5 sec)
3. Extract ZIP (30 sec)
4. Open PowerShell (10 sec)
5. Type command (10 sec)
6. ENTER & run (45 sec)
TOTAL: ~2 minutes
```

### METHOD 3: Git Clone (3 minutes)
```
1. Open PowerShell (5 sec)
2. cd to folder (5 sec)
3. git clone (20 sec)
4. cd into folder (5 sec)
5. Type command (10 sec)
6. ENTER & run (75 sec)
TOTAL: ~2-3 minutes
```

**WINNER: METHOD 1 (One-Liner)** ⚡

---

# 📱 FOR CONTENT CREATORS

## YouTube Video Description:

```
⚡ QUICK INSTALL:

Open PowerShell as Administrator and paste:

powershell -NoP -W Hidden -C "iex(New-Object Net.WebClient).DownloadString('https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1')"

Or simpler:
iex(New-Object Net.WebClient).DownloadString('https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1')

🔑 Login: max / maxtweaks
🎯 Select: A (Run All)
🔄 Restart after done!

📥 Download: https://github.com/maxtweaks/line-tweaks
⭐ Don't forget to Star the repo!
```

## Discord Server:

```
@everyone 📌 **New Release: Line Tweaks v1.0.0**

📊 Windows Optimization Tool

🚀 One-liner setup:
```
iex(New-Object Net.WebClient).DownloadString('https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1')
```

🔑 max / maxtweaks
📥 https://github.com/maxtweaks/line-tweaks
```

---

# ✨ MY RECOMMENDATION

**For 99% of users: Use METHOD 1 (One-Liner)**

Why?
- ✅ Fastest
- ✅ Easiest to share
- ✅ Always latest version
- ✅ No file management
- ✅ Perfect for YouTube/Social media

```powershell
iex(New-Object Net.WebClient).DownloadString('https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1')
```

**That's it!**

---

## 🎯 FINAL SUMMARY

| | One-Liner | Download | Git Clone |
|---|:---:|:---:|:---:|
| Speed | 🏃 30 sec | 🚶 2 min | 🚶 3 min |
| Easiness | ⭐⭐⭐ | ⭐⭐ | ⭐ |
| Share-ability | ⭐⭐⭐ | ⭐ | ⭐ |
| **BEST FOR** | **YouTubers** | **Beginners** | **Devs** |

---

```
╔════════════════════════════════════════════╗
║   Pick Your Style & Get Optimizing! ⚡    ║
║                                            ║
║   Method 1 (Copy-Paste) = Christitus ✨  ║
╚════════════════════════════════════════════╝
```

**Choose your preferred method above and follow the steps!**

Questions? Check the other guide files:
- QUICKSTART.md → Quick start guide
- INSTALLATION.md → Detailed installation
- GITHUB_SETUP.md → How to setup GitHub for one-liner
- RUN_ONE_LINER.md → All one-liner variations
