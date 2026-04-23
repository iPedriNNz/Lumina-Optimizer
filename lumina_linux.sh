#!/usr/bin/env bash
# ============================================================
#  LUMINA OPTIMUS — LINUX ENGINE (BRUTE FORCE v2.0)
#  Suporte: Debian, Ubuntu, Zorin, Mint
#  Uso: sudo bash lumina_linux.sh
# ============================================================

set -e

# --- Cores ---
RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'; 
CYAN='\033[0;36m'; BOLD='\033[1m'; NC='\033[0m'

# --- Verificação de Root ---
[[ $EUID -ne 0 ]] && echo -e "${RED}ERRO: Execute como root (sudo).${NC}" && exit 1

header() {
    clear
    echo -e "${CYAN}${BOLD}===================================================="
    echo -e "          LUMINA OPTIMUS - PERFORMANCE & SETUP      "
    echo -e "====================================================${NC}"
}

# --- 1. Repositórios e Atualizações ---
setup_repos() {
    echo -e "${YELLOW}[>>] Adicionando Repositórios Extras (Drivers & Apps)...${NC}"
    # PPA para drivers gráficos mais recentes (Mesa)
    add-apt-repository ppa:kisak/kisak-mesa -y
    # PPA para versões recentes de LibreOffice e Kernel (opcional)
    add-apt-repository ppa:libreoffice/ppa -y
    
    echo -e "${YELLOW}[>>] Configurando Atualizações Automáticas de Segurança...${NC}"
    apt install unattended-upgrades -y
    dpkg-reconfigure -plow unattended-upgrades
    
    apt update && apt full-upgrade -y
}

# --- 2. Otimização de Kernel (Agressiva) ---
kernel_brute() {
    echo -e "${YELLOW}[>>] Aplicando Tuning de Kernel...${NC}"
    cat <<EOF > /etc/sysctl.d/99-lumina-brute.conf
vm.swappiness=10
vm.vfs_cache_pressure=50
vm.dirty_ratio=10
vm.dirty_background_ratio=5
net.ipv4.tcp_fastopen=3
kernel.nmi_watchdog=0
EOF
    sysctl --system
}

# --- 3. Instalação de Programas Essenciais ---
install_apps() {
    echo -e "${YELLOW}[>>] Instalando Kit Essencial de Performance...${NC}"
    # htop (monitor), stacer (otimizador visual), fastfetch (info), vlc, chrome-stable
    # preload (pré-carrega apps), zram-config (compressão de RAM)
    
    # Adicionando Google Chrome
    wget -q -O - https://dl.google.com/linux/linux_signing_key.pub | gpg --dearmor > /usr/share/keyrings/google-chrome.gpg
    echo "deb [arch=amd64 signed-by=/usr/share/keyrings/google-chrome.gpg] http://dl.google.com/linux/chrome/deb/ stable main" > /etc/apt/sources.list.d/google-chrome.list
    
    apt update
    apt install -y htop stacer preload zram-config vlc google-chrome-stable curl git build-essential
    
    echo -e "${GREEN}[OK] Programas instalados com sucesso.${NC}"
}

# --- 4. Limpeza e Bloatware ---
clean_bloat() {
    echo -e "${YELLOW}[>>] Removendo pacotes desnecessários e limpando cache...${NC}"
    # Remove serviços que consomem RAM em notebooks antigos
    systemctl disable --now bluetooth.service ModemManager.service 2>/dev/null || true
    apt autoremove -y
    apt autoclean
}

# --- Menu Principal ---
while true; do
    header
    echo -e "1) Atualizar Sistema + Repositórios Extras (Mesa/Kisak)"
    echo -e "2) Aplicar Kernel Tuning (Performance de RAM/Disco)"
    echo -e "3) Instalar Apps Essenciais (Chrome, Stacer, VLC, etc)"
    echo -e "4) Limpeza de Bloatware (Desativar Serviços Inúteis)"
    echo -e "5) MODO BRUTO (Executar todas as etapas)"
    echo -e "q) Sair"
    echo -e "----------------------------------------------------"
    read -p "Escolha uma opção: " opt

    case $opt in
        1) setup_repos ;;
        2) kernel_brute ;;
        3) install_apps ;;
        4) clean_bloat ;;
        5) setup_repos; kernel_brute; install_apps; clean_bloat ;;
        q) exit 0 ;;
        *) echo -e "${RED}Opção inválida!${NC}" && sleep 1 ;;
    esac
    echo -e "\n${GREEN}Tarefa finalizada! Pressione Enter para voltar ao menu.${NC}"
    read
done
