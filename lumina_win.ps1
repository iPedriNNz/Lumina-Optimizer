# ============================================================
#  LUMINA OPTIMUS — WINDOWS ENGINE (7, 8, 10, 11)
#  Requisito: Executar como Administrador no PowerShell
# ============================================================

$Host.UI.RawUI.WindowTitle = "Lumina Optimus - Brute Force Engine"

function Show-Menu {
    Clear-Host
    Write-Host "====================================================" -ForegroundColor Cyan
    Write-Host "         LUMINA OPTIMUS - PERFORMANCE ENGINE        " -ForegroundColor Cyan
    Write-Host "====================================================" -ForegroundColor Cyan
    Write-Host "1) Limpeza de Disco e Otimização de Cache" -ForegroundColor Yellow
    Write-Host "2) Performance Bruta (Registro, CPU e RAM)" -ForegroundColor Yellow
    Write-Host "3) Desativar Telemetria e Debloat (Win 10/11)" -ForegroundColor Yellow
    Write-Host "4) Instalar Software Essencial (Ninite/Winget)" -ForegroundColor Yellow
    Write-Host "5) EXECUTAR TUDO (Full Optimization)" -ForegroundColor Yellow
    Write-Host "Q) Sair" -ForegroundColor Red
}

function Invoke-DiskClean {
    Write-Host "[*] Limpando arquivos temporários e lixeira..." -ForegroundColor Green
    Remove-Item -Path "$env:TEMP\*" -Recurse -Force -ErrorAction SilentlyContinue
    Remove-Item -Path "C:\Windows\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue
    # Limpa Cache de Windows Update (ganha muito espaço)
    Stop-Service -Name "wuauserv" -Force -ErrorAction SilentlyContinue
    Remove-Item -Path "C:\Windows\SoftwareDistribution\Download\*" -Recurse -Force -ErrorAction SilentlyContinue
    Start-Service -Name "wuauserv" -ErrorAction SilentlyContinue
}

function Invoke-RegistryTuning {
    Write-Host "[*] Aplicando Tuning de Registro e Performance..." -ForegroundColor Green
    # Desativa animações de janela (ganho imediato de fluidez)
    Set-ItemProperty -Path "HKCU:\Control Panel\Desktop" -Name "VisualFXSetting" -Value 2
    # Prioridade de CPU para apps em primeiro plano
    Set-ItemProperty -Path "HKLM:\System\CurrentControlSet\Control\PriorityControl" -Name "Win32PrioritySeparation" -Value 38
    # Desativar Hibernação
    powercfg -h off
}

function Invoke-Debloat {
    Write-Host "[*] Desativando Telemetria e Serviços Inúteis..." -ForegroundColor Green
    $Services = @("DiagTrack", "dmwappushservice", "SysMain", "WSearch", "XblAuthManager")
    foreach ($Svc in $Services) {
        Stop-Service -Name $Svc -ErrorAction SilentlyContinue
        Set-Service -Name $Svc -StartupType Disabled
    }
    # Desativar Cortana (Win 10)
    Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Windows Search" -Name "AllowCortana" -Value 0 -ErrorAction SilentlyContinue
}

function Invoke-AppInstall {
    Write-Host "[*] Instalando pacotes básicos..." -ForegroundColor Green
    if ($PSVersionTable.PSVersion.Major -ge 5) {
        # Tenta usar Winget (Win 10/11)
        winget install --id Google.Chrome --silent --accept-source-agreements
        winget install --id VideoLAN.VLC --silent
    } else {
        Write-Host "Sistema antigo detectado. Baixe os apps manualmente em ninite.com" -ForegroundColor Magenta
    }
}

# Loop Principal
while ($true) {
    Show-Menu
    $Choice = Read-Host "`nSelecione uma opção"
    switch ($Choice) {
        "1" { Invoke-DiskClean }
        "2" { Invoke-RegistryTuning }
        "3" { Invoke-Debloat }
        "4" { Invoke-AppInstall }
        "5" { Invoke-DiskClean; Invoke-RegistryTuning; Invoke-Debloat; Invoke-AppInstall }
        "Q" { exit }
        "q" { exit }
    }
    Write-Host "`nConcluído! Pressione qualquer tecla para voltar..." -ForegroundColor Green
    $null = [Console]::ReadKey($true)
}
