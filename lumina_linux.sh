#!/bin/bash

clear
echo "======================================="
echo "   Lumina-Optimus PRO (Universal Linux)"
echo "======================================="

# Detectar gerenciador de pacotes
if command -v apt >/dev/null; then PKG="apt"
elif command -v dnf >/dev/null; then PKG="dnf"
elif command -v pacman >/dev/null; then PKG="pacman"
else echo "Distro não suportada"; exit; fi

install_pkg() {
    if [ "$PKG" = "apt" ]; then sudo apt install -y "$@"
    elif [ "$PKG" = "dnf" ]; then sudo dnf install -y "$@"
    elif [ "$PKG" = "pacman" ]; then sudo pacman -S --noconfirm "$@"
    fi
}

# IA simples (detecção de hardware)
RAM=$(free -m | awk '/Mem:/ {print $2}')
CPU=$(nproc)

echo "CPU cores: $CPU | RAM: ${RAM}MB"

# OTIMIZAÇÕES BASE
kernel_opt() {
    sudo sysctl -w vm.swappiness=10
    sudo sysctl -w vm.dirty_ratio=10
}

zram_opt() {
    install_pkg zram-tools || install_pkg zram-generator
}

cpu_perf() {
    for gov in /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor; do
        echo performance | sudo tee $gov
    done
}

io_opt() {
    for disk in /sys/block/*/queue/scheduler; do
        echo mq-deadline | sudo tee $disk
    done
}

gamer_mode() {
    echo "Modo Gamer ativado"
    cpu_perf
    io_opt
    sudo renice -n -20 -p $$
}

ultra_mode() {
    echo "⚠️ Modo ULTRA"
    sudo systemctl disable bluetooth 2>/dev/null
    sudo systemctl disable cups 2>/dev/null
    sudo systemctl disable rsyslog 2>/dev/null
}

apps() {
    install_pkg htop preload
}

echo "1 - Modo Seguro"
echo "2 - Performance"
echo "3 - Gamer"
echo "4 - Ultra"
echo "0 - Sair"

read op

case $op in
1) kernel_opt ;;
2) kernel_opt; zram_opt; cpu_perf ;;
3) gamer_mode ;;
4) ultra_mode ;;
0) exit ;;
*) echo "Inválido" ;;
esac
