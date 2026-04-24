# ⚡ Lumina-Optimus PRO

Lumina-Optimus PRO é uma suíte avançada de otimização de sistema focada
em extrair o máximo desempenho de hardware antigo ou limitado.

------------------------------------------------------------------------

# 🚀 VISÃO GERAL

Este projeto aplica otimizações reais em:

-   CPU
-   RAM
-   Disco (HDD/SSD)
-   Serviços do sistema
-   Rede
-   Prioridade de processos

------------------------------------------------------------------------

# 🧠 MODOS DE OPERAÇÃO

## 🔧 Modo Seguro

Aplica apenas ajustes leves: - Redução do uso de swap - Nenhuma
alteração crítica

✔ Seguro para qualquer usuário

------------------------------------------------------------------------

## ⚡ Modo Performance

Equilíbrio ideal: - Ativa ZRAM - CPU em modo performance - Otimização de
disco

✔ Melhor escolha geral

------------------------------------------------------------------------

## 🎮 Modo Gamer

Foco em latência: - Prioriza CPU para apps - Reduz serviços em
background - Ajusta rede

✔ Ideal para jogos

------------------------------------------------------------------------

## 🔥 Modo Ultra Aggressive

Modo extremo: - Desativa serviços do sistema - Remove logs - Reduz
consumo ao mínimo

⚠️ Pode quebrar funcionalidades

------------------------------------------------------------------------

# 🐧 COMO USAR NO LINUX

## 📥 1. Baixar o script

``` bash
wget https://github.com/seuusuario/Lumina-Optimus/lumina_linux.sh
```

## 📁 2. Entrar na pasta (se necessário)

``` bash
cd ~/Downloads
```

## 🔐 3. Dar permissão

``` bash
chmod +x lumina_linux.sh
```

## ▶️ 4. Executar

``` bash
./lumina_linux.sh
```

## 🎯 5. Escolher modo

Digite: 1 Safe\
2 Performance\
3 Gamer\
4 Ultra

------------------------------------------------------------------------

# 🪟 COMO USAR NO WINDOWS

## 🛑 1. Abrir PowerShell (Admin)

## 🔓 2. Permitir execução

``` powershell
Set-ExecutionPolicy Bypass -Scope Process -Force
```

## 📁 3. Navegar

``` powershell
cd $env:USERPROFILE\Downloads
```

## ▶️ 4. Executar

``` powershell
.\lumina_win.ps1
```

## 🎯 5. Escolher modo

1 Safe\
2 Performance\
3 Gamer\
4 Ultra

------------------------------------------------------------------------

# ⚙️ EXPLICAÇÃO DAS OTIMIZAÇÕES

## SWAPPINESS

Menos uso de disco → mais rápido

## ZRAM

Mais RAM virtual

## CPU PERFORMANCE

CPU sempre no máximo

## I/O SCHEDULER

Melhor leitura/escrita

## Win32PrioritySeparation

Mais prioridade para apps

## SysMain OFF

Menos uso de disco

## Telemetria OFF

Menos processos ocultos

## Rede otimizada

Menor latência

------------------------------------------------------------------------

# 📦 SOFTWARES

Linux: - preload - htop - stacer - chrome

Windows: - chrome - vlc - 7zip

------------------------------------------------------------------------

# ⚠️ AVISO

Use com cuidado. Faça backup.

------------------------------------------------------------------------

# 📜 LICENÇA

MIT
