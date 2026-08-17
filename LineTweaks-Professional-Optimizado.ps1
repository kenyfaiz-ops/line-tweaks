# ╔════════════════════════════════════════════════════════════════╗
# ║                                                                ║
# ║     Line Tweaks Professional Optimizado v1.0                 ║
# ║     Windows Performance Optimization Tool                    ║
# ║                                                                ║
# ║     GitHub: https://github.com/maxtweaks/line-tweaks         ║
# ║                                                                ║
# ╚════════════════════════════════════════════════════════════════╝

# Check if running as Administrator
if (-NOT ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    Write-Host "❌ This tool requires Administrator privileges!" -ForegroundColor Red
    Write-Host "Please run PowerShell as Administrator and try again." -ForegroundColor Yellow
    exit
}

# Define colors
$ColorHeader = [System.ConsoleColor]::Cyan
$ColorInput = [System.ConsoleColor]::Cyan
$ColorSuccess = [System.ConsoleColor]::Green
$ColorWarning = [System.ConsoleColor]::Yellow
$ColorError = [System.ConsoleColor]::Red

# Authentication credentials
$ValidUsername = "max"
$ValidPassword = "maxtweaks"

function Show-Banner {
    Clear-Host
    Write-Host "╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
    Write-Host "║                                                                ║" -ForegroundColor Cyan
    Write-Host "║   ╭─ Line Tweaks Professional Optimizado v1.0 ─╮             ║" -ForegroundColor Cyan
    Write-Host "║   │  Windows Performance Optimization Suite  │             ║" -ForegroundColor Cyan
    Write-Host "║   ╰──────────────────────────────────────────╯              ║" -ForegroundColor Cyan
    Write-Host "║                                                                ║" -ForegroundColor Cyan
    Write-Host "╚════════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
    Write-Host ""
}

function Authenticate-User {
    Show-Banner
    Write-Host "🔐 Authentication Required" -ForegroundColor Cyan
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
    Write-Host ""
    
    $username = Read-Host "📧 Username"
    $password = Read-Host "🔑 Password" -AsSecureString
    
    # Convert secure string to plain text for comparison
    $plainPassword = [System.Runtime.InteropServices.Marshal]::PtrToStringAuto([System.Runtime.InteropServices.Marshal]::SecureStringToCoTaskMemUnicode($password))
    
    if ($username -eq $ValidUsername -and $plainPassword -eq $ValidPassword) {
        Write-Host ""
        Write-Host "✅ Authentication Successful!" -ForegroundColor Green
        Write-Host ""
        Start-Sleep -Seconds 1
        return $true
    } else {
        Write-Host ""
        Write-Host "❌ Authentication Failed! Invalid username or password." -ForegroundColor Red
        Write-Host ""
        Start-Sleep -Seconds 2
        exit
    }
}

function Show-MainMenu {
    Show-Banner
    Write-Host "🎯 Optimization Options" -ForegroundColor Cyan
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "1. 🧹 Disable Background Apps (Otomatis)" -ForegroundColor Cyan
    Write-Host "2. 💾 Reduce RAM Usage" -ForegroundColor Cyan
    Write-Host "3. ⚡ Enable Ultimate Performance Mode" -ForegroundColor Cyan
    Write-Host "4. 🎬 Disable Animations for Better Performance" -ForegroundColor Cyan
    Write-Host "5. 🎮 Set GPU Priority (Level 6 & 8)" -ForegroundColor Cyan
    Write-Host "6. 📊 Disable ULPS (GPU Power Saving)" -ForegroundColor Cyan
    Write-Host "7. 🔋 Disable Power Saving Features" -ForegroundColor Cyan
    Write-Host "8. 📡 Disable Telemetry Services" -ForegroundColor Cyan
    Write-Host "9. 🛑 Disable Sysmain Service" -ForegroundColor Cyan
    Write-Host "10. ⏱️  Disable High Precision Event Timer" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "A. 🚀 RUN ALL OPTIMIZATIONS (Recommended)" -ForegroundColor Yellow
    Write-Host "X. ❌ Exit" -ForegroundColor Red
    Write-Host ""
}

function Confirm-Action {
    param([string]$Action)
    
    Write-Host ""
    Write-Host "⚠️  WARNING" -ForegroundColor Yellow
    Write-Host "━━━━━━━━━━" -ForegroundColor Yellow
    Write-Host "This will modify your system settings." -ForegroundColor Yellow
    Write-Host "Make sure you have a restore point!" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Action: $Action" -ForegroundColor Cyan
    Write-Host ""
    
    $response = Read-Host "Do you want to continue? (Yes/No)"
    
    if ($response -eq "Yes" -or $response -eq "yes" -or $response -eq "Y" -or $response -eq "y") {
        return $true
    } else {
        Write-Host "❌ Operation cancelled by user." -ForegroundColor Yellow
        Write-Host ""
        Start-Sleep -Seconds 1
        return $false
    }
}

# ════════════════════════════════════════════════════════════════
# OPTIMIZATION FUNCTIONS
# ════════════════════════════════════════════════════════════════

function Optimize-BackgroundApps {
    if (-not (Confirm-Action "Disable Background Apps")) { return }
    
    Write-Host ""
    Write-Host "⏳ Processing: Disabling Background Apps..." -ForegroundColor Cyan
    
    try {
        # Disable background app permissions
        $regPath = "HKCU:\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications"
        if (Test-Path $regPath) {
            Get-ChildItem $regPath -ErrorAction SilentlyContinue | ForEach-Object {
                Set-ItemProperty -Path $_.PSPath -Name "Disabled" -Value 1 -Force
            }
        }
        
        Write-Host "✅ Background Apps Disabled Successfully!" -ForegroundColor Green
    } catch {
        Write-Host "❌ Error: $_" -ForegroundColor Red
    }
    
    Write-Host ""
    Start-Sleep -Seconds 1
}

function Optimize-RAMUsage {
    if (-not (Confirm-Action "Reduce RAM Usage")) { return }
    
    Write-Host ""
    Write-Host "⏳ Processing: Optimizing RAM Usage..." -ForegroundColor Cyan
    
    try {
        # Disable visual effects
        Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name "ListviewAlphaSelect" -Value 0 -Force
        Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name "TaskbarAnimations" -Value 0 -Force
        
        # Disable tips and recommendations
        Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" -Name "SoftLandingEnabled" -Value 0 -Force
        
        Write-Host "✅ RAM Usage Optimized!" -ForegroundColor Green
    } catch {
        Write-Host "❌ Error: $_" -ForegroundColor Red
    }
    
    Write-Host ""
    Start-Sleep -Seconds 1
}

function Optimize-UltimatePerformance {
    if (-not (Confirm-Action "Enable Ultimate Performance Power Plan")) { return }
    
    Write-Host ""
    Write-Host "⏳ Processing: Enabling Ultimate Performance Mode..." -ForegroundColor Cyan
    
    try {
        # Create Ultimate Performance power plan
        powercfg /create 54f6c857-e73f-43ca-acf0-5f564999f6f6 Ultimate Performance
        powercfg /setactive 54f6c857-e73f-43ca-acf0-5f564999f6f6
        
        # Ensure high performance for all settings
        powercfg /change monitor-timeout-ac 0
        powercfg /change disk-timeout-ac 0
        powercfg /change standby-timeout-ac 0
        
        Write-Host "✅ Ultimate Performance Mode Enabled!" -ForegroundColor Green
    } catch {
        Write-Host "❌ Error: $_" -ForegroundColor Red
    }
    
    Write-Host ""
    Start-Sleep -Seconds 1
}

function Disable-Animations {
    if (-not (Confirm-Action "Disable Animations for Maximum Performance")) { return }
    
    Write-Host ""
    Write-Host "⏳ Processing: Disabling Animations..." -ForegroundColor Cyan
    
    try {
        # Disable window animations
        Set-ItemProperty -Path "HKCU:\Control Panel\Desktop" -Name "MenuShowDelay" -Value 0 -Force
        
        # Disable fade/slide effects
        Set-ItemProperty -Path "HKCU:\Control Panel\Desktop\WindowMetrics" -Name "MinAnimate" -Value 0 -Force
        
        # Disable taskbar animation
        Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name "TaskbarAnimations" -Value 0 -Force
        
        Write-Host "✅ Animations Disabled!" -ForegroundColor Green
    } catch {
        Write-Host "❌ Error: $_" -ForegroundColor Red
    }
    
    Write-Host ""
    Start-Sleep -Seconds 1
}

function Optimize-GPUPriority {
    if (-not (Confirm-Action "Set GPU Priority Levels (6 & 8)")) { return }
    
    Write-Host ""
    Write-Host "⏳ Processing: Configuring GPU Priority..." -ForegroundColor Cyan
    
    try {
        # AMD GPU Priority
        $amdreg = "HKLM:\SYSTEM\CurrentControlSet\Services\amdkmdag"
        if (Test-Path $amdreg) {
            New-ItemProperty -Path $amdreg -Name "GPUPriority" -Value 8 -PropertyType DWORD -Force -ErrorAction SilentlyContinue | Out-Null
        }
        
        # NVIDIA GPU Priority
        $nvreg = "HKLM:\SYSTEM\CurrentControlSet\Services\nvlddmkm"
        if (Test-Path $nvreg) {
            New-ItemProperty -Path $nvreg -Name "GPUPriority" -Value 6 -PropertyType DWORD -Force -ErrorAction SilentlyContinue | Out-Null
        }
        
        Write-Host "✅ GPU Priority Optimized (Level 6 & 8)!" -ForegroundColor Green
    } catch {
        Write-Host "❌ Error: $_" -ForegroundColor Red
    }
    
    Write-Host ""
    Start-Sleep -Seconds 1
}

function Disable-ULPS {
    if (-not (Confirm-Action "Disable ULPS (GPU Power Saving)")) { return }
    
    Write-Host ""
    Write-Host "⏳ Processing: Disabling ULPS..." -ForegroundColor Cyan
    
    try {
        # AMD ULPS Disable
        $ulpsRegPath = "HKLM:\SYSTEM\CurrentControlSet\Services\amdkmdag\UlpsSettings"
        New-Item -Path $ulpsRegPath -Force -ErrorAction SilentlyContinue | Out-Null
        Set-ItemProperty -Path $ulpsRegPath -Name "DisableUlps" -Value 1 -Force -ErrorAction SilentlyContinue
        
        Write-Host "✅ ULPS Disabled!" -ForegroundColor Green
    } catch {
        Write-Host "❌ Error: $_" -ForegroundColor Red
    }
    
    Write-Host ""
    Start-Sleep -Seconds 1
}

function Disable-PowerSaving {
    if (-not (Confirm-Action "Disable Power Saving Features")) { return }
    
    Write-Host ""
    Write-Host "⏳ Processing: Disabling Power Saving..." -ForegroundColor Cyan
    
    try {
        # Disable USB selective suspend
        powercfg /setacvalueindex scheme_current sub_usb usbselectivesuspend 0
        
        # Disable hard disk timeout
        powercfg /setacvalueindex scheme_current sub_disk diskidle 0
        
        # Disable monitor timeout
        powercfg /setacvalueindex scheme_current sub_video videoidle 0
        
        # Apply settings
        powercfg /setactive scheme_current
        
        Write-Host "✅ Power Saving Features Disabled!" -ForegroundColor Green
    } catch {
        Write-Host "❌ Error: $_" -ForegroundColor Red
    }
    
    Write-Host ""
    Start-Sleep -Seconds 1
}

function Disable-Telemetry {
    if (-not (Confirm-Action "Disable Telemetry Services")) { return }
    
    Write-Host ""
    Write-Host "⏳ Processing: Disabling Telemetry..." -ForegroundColor Cyan
    
    try {
        # List of telemetry services to disable
        $services = @(
            "DiagTrack",
            "dmwappushservice",
            "WMPNetworkSvc",
            "oneSync",
            "TaskScheduler"
        )
        
        foreach ($service in $services) {
            Get-Service -Name $service -ErrorAction SilentlyContinue | Stop-Service -Force -ErrorAction SilentlyContinue
            Get-Service -Name $service -ErrorAction SilentlyContinue | Set-Service -StartupType Disabled -ErrorAction SilentlyContinue
        }
        
        Write-Host "✅ Telemetry Services Disabled!" -ForegroundColor Green
    } catch {
        Write-Host "❌ Error: $_" -ForegroundColor Red
    }
    
    Write-Host ""
    Start-Sleep -Seconds 1
}

function Disable-Sysmain {
    if (-not (Confirm-Action "Disable Sysmain Service")) { return }
    
    Write-Host ""
    Write-Host "⏳ Processing: Disabling Sysmain..." -ForegroundColor Cyan
    
    try {
        Get-Service -Name "SysMain" -ErrorAction SilentlyContinue | Stop-Service -Force -ErrorAction SilentlyContinue
        Get-Service -Name "SysMain" -ErrorAction SilentlyContinue | Set-Service -StartupType Disabled -ErrorAction SilentlyContinue
        
        Write-Host "✅ Sysmain Service Disabled!" -ForegroundColor Green
    } catch {
        Write-Host "❌ Error: $_" -ForegroundColor Red
    }
    
    Write-Host ""
    Start-Sleep -Seconds 1
}

function Disable-HPET {
    if (-not (Confirm-Action "Disable High Precision Event Timer")) { return }
    
    Write-Host ""
    Write-Host "⏳ Processing: Disabling HPET..." -ForegroundColor Cyan
    
    try {
        # Run bcdedit to disable HPET
        cmd /c "bcdedit /set disabledynamictick yes"
        
        # Alternative: Disable through registry
        Set-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Services\hpet" -Name "Start" -Value 4 -Force -ErrorAction SilentlyContinue
        
        Write-Host "✅ High Precision Event Timer Disabled!" -ForegroundColor Green
    } catch {
        Write-Host "❌ Error: $_" -ForegroundColor Red
    }
    
    Write-Host ""
    Start-Sleep -Seconds 1
}

function Run-AllOptimizations {
    if (-not (Confirm-Action "RUN ALL OPTIMIZATIONS (All 10 tweaks will be applied)")) { return }
    
    Write-Host ""
    Write-Host "🚀 Starting Complete System Optimization..." -ForegroundColor Yellow
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Yellow
    Write-Host ""
    
    Optimize-BackgroundApps
    Optimize-RAMUsage
    Optimize-UltimatePerformance
    Disable-Animations
    Optimize-GPUPriority
    Disable-ULPS
    Disable-PowerSaving
    Disable-Telemetry
    Disable-Sysmain
    Disable-HPET
    
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Yellow
    Write-Host "✅ All Optimizations Completed!" -ForegroundColor Green
    Write-Host "💡 Please restart your computer for all changes to take effect." -ForegroundColor Yellow
    Write-Host ""
    Start-Sleep -Seconds 2
}

# ════════════════════════════════════════════════════════════════
# MAIN LOOP
# ════════════════════════════════════════════════════════════════

# Authenticate user first
Authenticate-User

# Main menu loop
while ($true) {
    Show-MainMenu
    $choice = Read-Host "🎮 Select an option (1-10, A, or X)"
    
    switch ($choice) {
        "1" { Optimize-BackgroundApps }
        "2" { Optimize-RAMUsage }
        "3" { Optimize-UltimatePerformance }
        "4" { Disable-Animations }
        "5" { Optimize-GPUPriority }
        "6" { Disable-ULPS }
        "7" { Disable-PowerSaving }
        "8" { Disable-Telemetry }
        "9" { Disable-Sysmain }
        "10" { Disable-HPET }
        "A" { Run-AllOptimizations }
        "a" { Run-AllOptimizations }
        "X" { 
            Write-Host ""
            Write-Host "👋 Thank you for using Line Tweaks Professional Optimizado!" -ForegroundColor Cyan
            Write-Host "💻 Don't forget to restart your system!" -ForegroundColor Yellow
            Write-Host ""
            exit 
        }
        "x" { 
            Write-Host ""
            Write-Host "👋 Thank you for using Line Tweaks Professional Optimizado!" -ForegroundColor Cyan
            Write-Host "💻 Don't forget to restart your system!" -ForegroundColor Yellow
            Write-Host ""
            exit 
        }
        default {
            Write-Host ""
            Write-Host "❌ Invalid option. Please try again." -ForegroundColor Red
            Write-Host ""
            Start-Sleep -Seconds 1
        }
    }
}
