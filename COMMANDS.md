# 🖥️ PowerShell Commands Reference

**Copy-paste ready commands untuk menjalankan Line Tweaks Professional Optimizado**

---

## 1️⃣ Setup & Preparation

### Set Execution Policy (One-time setup)
```powershell
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope CurrentUser -Force
```

### Navigate to Script Location
```powershell
cd C:\Users\YourUsername\Downloads
```
*Ganti `YourUsername` dan path sesuai lokasi file Anda*

### List Files di Folder Saat Ini
```powershell
Get-ChildItem
```

---

## 2️⃣ Run Script Commands

### Run Script (Recommended Way)
```powershell
.\LineTweaks-Professional-Optimizado.ps1
```

### Run Script dengan Admin Override
```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File ".\LineTweaks-Professional-Optimizado.ps1"
```

### Run Script dari Custom Path
```powershell
& "C:\Path\To\Your\LineTweaks-Professional-Optimizado.ps1"
```

### Run Script dan Exit Saat Selesai
```powershell
.\LineTweaks-Professional-Optimizado.ps1 -NoExit
```

---

## 3️⃣ Pre-Optimization Commands

### Create Restore Point (SANGAT PENTING!)
```powershell
Checkpoint-Computer -Description "Before Line Tweaks Optimization"
```

### List All Restore Points
```powershell
Get-ComputerRestorePoint | Select-Object -Last 5
```

### Check System Drive Space
```powershell
Get-Volume | Where-Object {$_.DriveLetter -eq 'C'}
```

### Backup Registry (Optional)
```powershell
reg export HKEY_LOCAL_MACHINE backup_hklm.reg
reg export HKEY_CURRENT_USER backup_hkcu.reg
```

---

## 4️⃣ System Information Commands

### Check PowerShell Version
```powershell
$PSVersionTable.PSVersion
```

### Check If Running As Administrator
```powershell
[bool](([System.Security.Principal.WindowsIdentity]::GetCurrent()).groups -match "S-1-5-32-544")
```

### Get System Info
```powershell
systeminfo
```

### Check Windows Version
```powershell
Get-ComputerInfo -Property "OsName","OsVersion"
```

### Check Total RAM
```powershell
Get-ComputerInfo | Select-Object CsPhyicallyInstalledSystemMemory
```

---

## 5️⃣ Monitor Performance (Before & After)

### Check RAM Usage (Before Optimization)
```powershell
Get-Process | Measure-Object -Property WorkingSet -Sum | 
    ForEach-Object {$_.Sum / 1GB}
```

### Check CPU Usage
```powershell
Get-WmiObject win32_processor | Select-Object LoadPercentage
```

### List Top 10 Processes by Memory
```powershell
Get-Process | Sort-Object WorkingSet -Descending | 
    Select-Object -First 10 Name,WorkingSet
```

### Monitor System Performance in Real-Time
```powershell
while($true) {
    Clear-Host
    Write-Host "RAM:" ((Get-WmiObject -Class win32_operatingsystem).TotalVisibleMemorySize - (Get-WmiObject -Class win32_operatingsystem).FreePhysicalMemory) / 1MB "MB"
    Write-Host "CPU:" (Get-WmiObject win32_processor).LoadPercentage "%"
    Start-Sleep -Seconds 1
}
```

---

## 6️⃣ Service Management Commands

### Stop Specific Service
```powershell
Stop-Service -Name "ServiceName" -Force
```

### Disable Specific Service
```powershell
Set-Service -Name "ServiceName" -StartupType Disabled
```

### Get All Services Status
```powershell
Get-Service | Format-Table Name,Status,StartType
```

### Check Sysmain Service Status
```powershell
Get-Service -Name "SysMain"
```

### Check Telemetry Services
```powershell
Get-Service | Where-Object {$_.Name -like "*DiagTrack*" -or $_.Name -like "*Dmwapp*"}
```

---

## 7️⃣ Registry Commands (Advanced)

### Backup Registry Hive
```powershell
reg export HKEY_LOCAL_MACHINE\SOFTWARE backup_software.reg
```

### Check Registry Value
```powershell
Get-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Services\SysMain" -Name "Start"
```

### Set Registry Value
```powershell
Set-ItemProperty -Path "HKLM:\Path\To\Key" -Name "ValueName" -Value 0
```

### Remove Registry Value
```powershell
Remove-ItemProperty -Path "HKLM:\Path\To\Key" -Name "ValueName"
```

---

## 8️⃣ Power Plan Commands

### List All Power Plans
```powershell
powercfg /list
```

### Get Current Power Plan
```powershell
powercfg /getactivescheme
```

### Set to Ultimate Performance
```powershell
powercfg /create 54f6c857-e73f-43ca-acf0-5f564999f6f6 "Ultimate Performance"
powercfg /setactive 54f6c857-e73f-43ca-acf0-5f564999f6f6
```

### Set to High Performance
```powershell
powercfg /list
# Copy GUID dan jalankan:
powercfg /setactive [GUID]
```

### Disable Monitor Timeout (AC Power)
```powershell
powercfg /change monitor-timeout-ac 0
```

### Disable Disk Timeout (AC Power)
```powershell
powercfg /change disk-timeout-ac 0
```

---

## 9️⃣ GPU Priority Commands

### Check AMD GPU Priority
```powershell
Get-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Services\amdkmdag" -Name "GPUPriority"
```

### Check NVIDIA GPU Priority
```powershell
Get-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Services\nvlddmkm" -Name "GPUPriority"
```

### Set AMD GPU Priority to 8
```powershell
New-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Services\amdkmdag" `
    -Name "GPUPriority" -Value 8 -PropertyType DWORD -Force
```

---

## 🔟 Animation & Visual Effects

### Disable All Animations
```powershell
Set-ItemProperty -Path "HKCU:\Control Panel\Desktop" -Name "MenuShowDelay" -Value 0
Set-ItemProperty -Path "HKCU:\Control Panel\Desktop\WindowMetrics" -Name "MinAnimate" -Value 0
```

### Check Animation Status
```powershell
Get-ItemProperty -Path "HKCU:\Control Panel\Desktop" -Name "MenuShowDelay"
Get-ItemProperty -Path "HKCU:\Control Panel\Desktop\WindowMetrics" -Name "MinAnimate"
```

---

## 🔧 Advanced Tweaks

### Disable HPET (High Precision Event Timer)
```powershell
bcdedit /set disabledynamictick yes
```

### Check HPET Status
```powershell
bcdedit /enum | Select-String "disabledynamictick"
```

### Enable HPET (Undo)
```powershell
bcdedit /set disabledynamictick no
```

### Disable USB Selective Suspend
```powershell
powercfg /setacvalueindex scheme_current sub_usb usbselectivesuspend 0
```

### Disable Fast Startup
```powershell
reg add "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\Session Manager\Power" `
    /v HibernationFile /t REG_DWORD /d 0
```

---

## 🔄 Troubleshooting Commands

### Restart System
```powershell
Restart-Computer
```

### Restart System in 60 Seconds
```powershell
Restart-Computer -Delay 60
```

### Shutdown System
```powershell
Stop-Computer
```

### Undo Changes (System Restore)
```powershell
rstrui.exe
```

### Open Device Manager
```powershell
devmgmt.msc
```

### Open Services
```powershell
services.msc
```

### Open Registry Editor
```powershell
regedit.exe
```

### Open Task Manager
```powershell
taskmgr.exe
```

### Open System Properties
```powershell
sysdm.cpl
```

### Check System Event Log
```powershell
Get-EventLog -LogName System -Newest 10
```

---

## 📊 Performance Report Generation

### Generate Detailed System Report
```powershell
$report = @()
$report += "=== SYSTEM REPORT ==="
$report += "Date: $(Get-Date)"
$report += "Computer: $(hostname)"
$report += "OS: $(Get-ComputerInfo | Select-Object OsName)"
$report += "PowerShell: $($PSVersionTable.PSVersion)"
$report += "RAM Total: $((Get-ComputerInfo | Select-Object CsPhyicallyInstalledSystemMemory).CsPhyicallyInstalledSystemMemory / 1GB) GB"
$report | Out-File "C:\system_report.txt"
Write-Host "Report saved to C:\system_report.txt"
```

### Export System Info to CSV
```powershell
Get-Process | Select-Object Name,WorkingSet,CPU | 
    Export-Csv -Path "C:\processes.csv" -NoTypeInformation
```

---

## 🚀 One-Liner Commands

### Download & Run Script Directly
```powershell
Invoke-WebRequest -Uri "https://raw.githubusercontent.com/maxtweaks/line-tweaks/main/LineTweaks-Professional-Optimizado.ps1" `
    -OutFile $env:TEMP\LineTweaks.ps1; `
& $env:TEMP\LineTweaks.ps1
```

### Set Execution Policy & Run
```powershell
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope CurrentUser -Force; `
.\LineTweaks-Professional-Optimizado.ps1
```

### Create Restore Point & Run Script
```powershell
Checkpoint-Computer -Description "Before Line Tweaks"; `
.\LineTweaks-Professional-Optimizado.ps1
```

---

## 📝 Batch Scripts (.bat)

### Save as file dan jalankan di Command Prompt

**File: run-linetweak.bat**
```batch
@echo off
REM Check if running as Admin
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Please run as Administrator!
    pause
    exit /b 1
)

REM Change to script directory
cd /d %~dp0

REM Set execution policy
powershell -NoProfile -Command "Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope CurrentUser -Force"

REM Run script
powershell -NoProfile -ExecutionPolicy Bypass -File "LineTweaks-Professional-Optimizado.ps1"

pause
```

---

## 📞 Help & Support Commands

### Get PowerShell Help
```powershell
Get-Help Set-ItemProperty -Full
Get-Help Get-Service -Full
Get-Help Stop-Service -Full
```

### List All Available Commands
```powershell
Get-Command -CommandType Cmdlet | Select-Object Name
```

### Get Command Syntax
```powershell
Get-Command -Name "Restart-Computer" -Syntax
```

---

## 💾 Backup & Recovery Commands

### Backup All Services Configuration
```powershell
Get-Service | Select-Object Name,Status,StartType | `
    Export-Csv -Path "C:\services_backup.csv" -NoTypeInformation
```

### Backup All Registry Settings
```powershell
reg export HKEY_LOCAL_MACHINE C:\registry_backup.reg
```

### Verify Script Integrity
```powershell
$scriptHash = (Get-FileHash .\LineTweaks-Professional-Optimizado.ps1).Hash
Write-Host "Script Hash: $scriptHash"
```

---

**🎯 Tips:**
- Copy command langsung ke PowerShell Admin
- Tunggu command selesai sebelum menjalankan command berikutnya
- Buat Restore Point sebelum menjalankan perintah registry/service
- Restart computer setelah perubahan signifikan

**⚠️ Hati-hati dengan perintah yang mengubah registry atau services!**

---

*Last Updated: 2024*
*Line Tweaks Professional Optimizado v1.0*
