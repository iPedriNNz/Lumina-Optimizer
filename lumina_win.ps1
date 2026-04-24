Write-Host "Lumina-Optimus PRO"

# Detectar RAM
$ram = (Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory / 1MB
Write-Host "RAM detectada: $ram MB"

function SafeMode {
    powercfg -h off
}

function PerformanceMode {
    Set-ItemProperty "HKLM:\SYSTEM\CurrentControlSet\Control\PriorityControl" `
    -Name Win32PrioritySeparation -Value 38
}

function GamerMode {
    Write-Host "Modo Gamer"
    netsh int tcp set global autotuninglevel=highlyrestricted
    Stop-Service SysMain -Force -ErrorAction SilentlyContinue
}

function UltraMode {
    Write-Host "⚠️ ULTRA MODE"
    $services = "SysMain","DiagTrack","WSearch"
    foreach ($s in $services) {
        Stop-Service $s -Force -ErrorAction SilentlyContinue
        Set-Service $s -StartupType Disabled
    }
}

Write-Host "1 Safe | 2 Performance | 3 Gamer | 4 Ultra"
$op = Read-Host "Escolha"

switch ($op) {
    1 { SafeMode }
    2 { PerformanceMode }
    3 { GamerMode }
    4 { UltraMode }
}
