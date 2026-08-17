# ⚡ Quick Start Guide

## 🚀 Mulai dalam 3 Menit

### **Step 1: Download File** (30 detik)

Download file `LineTweaks-Professional-Optimizado.ps1` dari GitHub.

### **Step 2: Buka PowerShell Admin** (30 detik)

#### Cara Termudah:
1. Tekan `Win + X` bersamaan
2. Pilih `Windows PowerShell (Admin)` atau `Windows Terminal (Admin)`
3. Klik `Yes` saat diminta UAC

#### Cara Alternatif:
- Buka Cortana / Search
- Ketik "PowerShell"
- Klik kanan → "Run as Administrator"

### **Step 3: Jalankan Script** (2 menit)

Salin dan paste command berikut ke PowerShell:

```powershell
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope CurrentUser -Force
cd Desktop
.\LineTweaks-Professional-Optimizado.ps1
```

> **Note**: Ganti `Desktop` dengan folder tempat Anda menyimpan script

---

## 🔑 Login Credentials

Ketika diminta, masukkan:

| Field | Value |
|-------|-------|
| **Username** | `max` |
| **Password** | `maxtweaks` |

---

## 📋 Menu Pilihan

```
🎯 Optimization Options
━━━━━━━━━━━━━━━━━━━━━━
1. 🧹 Disable Background Apps
2. 💾 Reduce RAM Usage  
3. ⚡ Enable Ultimate Performance
4. 🎬 Disable Animations
5. 🎮 Set GPU Priority
6. 📊 Disable ULPS
7. 🔋 Disable Power Saving
8. 📡 Disable Telemetry
9. 🛑 Disable Sysmain
10. ⏱️  Disable HPET

A. 🚀 RUN ALL (Recommended)
X. ❌ Exit
```

### Rekomendasi:
- **Untuk Gaming**: Pilih A (Run All)
- **Untuk General Use**: Pilih 1, 2, 3, 7, 8, 9
- **Untuk Laptops**: Jauhkan 3, 6, 7 (akan drain battery)

---

## ✅ Konfirmasi

Setiap optimasi akan menampilkan warning:

```
⚠️  WARNING
━━━━━━━━━━
Action: Disable Background Apps
Do you want to continue? (Yes/No): Yes
```

Ketik `Yes` atau `y` untuk lanjut.

---

## 🎉 Selesai!

Setelah semua selesai:

```
✅ All Optimizations Completed!
💡 Please restart your computer for all changes to take effect.
```

**Restart komputer Anda!**

```powershell
Restart-Computer
```

---

## 📊 Hasil yang Akan Anda Lihat

✔️ **Performa lebih cepat**
✔️ **RAM usage lebih rendah**
✔️ **Boot time lebih singkat**
✔️ **Gaming lebih smooth**
✔️ **Responsivitas meningkat**

---

## 🆘 Jika Ada Error

### Error: "Running scripts is disabled"
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Error: "Access Denied"
- Pastikan PowerShell dibuka **As Administrator**
- Klik kanan PowerShell → Run as Administrator

### Performa Menurun
Gunakan **System Restore**:
1. Tekan `Win + R`
2. Ketik `rstrui.exe`
3. Pilih restore point sebelum optimasi

---

## 💾 Backup Penting!

Sebelum jalankan, buat Restore Point:

```powershell
Checkpoint-Computer -Description "Before Line Tweaks"
```

---

## ⚙️ Advanced (Opsional)

### Mengubah Password
Edit file script di bagian:
```powershell
$ValidUsername = "max"
$ValidPassword = "maxtweaks"
```

### Mengubah Warna
Ganti "Cyan" dengan warna lain:
- `Cyan` = Biru Muda (default)
- `Blue` = Biru
- `Green` = Hijau
- `Yellow` = Kuning

---

## 📱 Help & Support

- 📖 **Full Guide**: Baca README.md
- 🐛 **Report Bug**: GitHub Issues
- 💬 **Questions**: GitHub Discussions

---

## ✨ Tips Bonus

### 1. Jalankan Secara Berkala
```
Bulanan: 1x
Sebelum Gaming: Sebelumnya
Saat Terasa Lambat: Kapan saja
```

### 2. Kombinasi Optimal
**Untuk Gaming:**
- Option A (Run All)

**Untuk Productivity:**
- 2, 3, 7, 8, 9

**Untuk Laptop Battery:**
- Jangan jalankan 3, 6, 7

### 3. Monitor Hasil
Buka **Task Manager** (`Ctrl + Shift + Esc`):
- RAM usage turun ~20%
- CPU usage turun ~10%
- Boot time lebih cepat

---

## 🎯 Checklist

Sebelum menjalankan:
- [ ] Buat Restore Point
- [ ] Backup important files
- [ ] Close running applications
- [ ] Buka PowerShell as Admin

Sesudah selesai:
- [ ] Restart komputer
- [ ] Monitor system performance
- [ ] Jika ada issue, gunakan Restore

---

**🚀 Enjoy the Speed!**

```
╔════════════════════════════════╗
║   System Optimized! ⚡         ║
║   Ready to Dominate! 💪        ║
╚════════════════════════════════╝
```
