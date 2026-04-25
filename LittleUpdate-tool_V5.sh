#!/bin/bash

# --- PALETA DE COLORES PREMIUM ---
BG_CYAN='\033[48;5;39m'
BG_MAGENTA='\033[48;5;198m'
FG_BLACK='\033[38;5;16m'
CYAN='\033[38;5;51m'
MAGENTA='\033[38;5;201m'
VERDE='\033[38;5;82m'
AMARILLO='\033[38;5;226m'
ROJO='\033[38;5;196m'
BLANCO='\033[1;37m'
GRIS='\033[38;5;242m'
NC='\033[0m' 

# --- ANIMACIÓN DE CARGA ---
espera_visual() {
    local mensaje=$1
    echo -ne "${AMARILLO}  [wait] ${mensaje}${NC}"
    for i in {1..3}; do echo -ne "${AMARILLO}.${NC}"; sleep 0.2; done
    echo -e ""
}

# --- BANNER ULTRA VISUAL STYLE ---
dibujar_banner() {
    clear
    echo -e "${GRIS}  ░▒▓████████████████████████████████████████████████████████████▓▒░${NC}"
    
    echo -e "${MAGENTA}      _     ___ _____ _____ _     _____   _   _ ____  ____    _  _____ _____ ${NC}"
    echo -e "${MAGENTA}     | |   |_ _|_   _|_   _| |   | ____| | | | |  _ \|  _ \  / \|_   _| ____|${NC}"
    echo -e "${MAGENTA}     | |    | |  | |   | | | |   |  _|   | | | | |_) | | | |/ _ \ | | |  _|  ${NC}"
    echo -e "${MAGENTA}     | |___ | |  | |   | | | |___| |___  | |_| |  __/| |_/ / ___ \| | | |___ ${NC}"
    echo -e "${MAGENTA}     |_____|___| |_|   |_| |_____|_____|  \___/|_|   |____/_/   \_\_| |_____|${NC}"
    echo -e "${MAGENTA}                            _____ ___   ___  _     ${NC}"
    echo -e "${MAGENTA}                           |_   _/ _ \ / _ \| |    ${NC}"
    echo -e "${MAGENTA}                             | || | | | | | | |    ${NC}"
    echo -e "${MAGENTA}                             | || |_| | |_| | |___ ${NC}"
    echo -e "${MAGENTA}                             |_| \___/ \___/|_____|${NC}"
    
    local kernel_val=$(uname -r | cut -d'-' -f1)
    local user_val=$(whoami)
    local ip_val=$(hostname -I | awk '{print $1}')
    [[ -z "$ip_val" ]] && ip_val="Offline"
    local os_val="Kali"

    local raw_info=" KERNEL: ${kernel_val} │ USER: ${user_val} │ IP: ${ip_val} │ OS: ${os_val} "
    local len=${#raw_info}

    echo -ne "  ${CYAN}┏"
    printf '%.0s━' $(seq 1 $len)
    echo -e "┓${NC}"

    echo -e "  ${CYAN}┃${NC}${BLANCO} KERNEL:${NC} ${kernel_val} ${GRIS}│${NC} ${BLANCO}USER:${NC} ${VERDE}${user_val}${NC} ${GRIS}│${NC} ${BLANCO}IP:${NC} ${AMARILLO}${ip_val}${NC} ${GRIS}│${NC} ${BLANCO}OS:${NC} ${os_val} ${CYAN}┃${NC}"

    echo -ne "  ${CYAN}┗"
    printf '%.0s━' $(seq 1 $len)
    echo -e "┛${NC}"
}

separador() {
    echo -e "${GRIS}  ────────────────────────────────────────────────────────────────────${NC}"
}

# --- FUNCIÓN ESPACIO (DISEÑO DINÁMICO) ---
mostrar_espacio() {
    local DISCO_INFO=$(df -h / | awk 'NR==2 {print $2"|"$3"|"$4"|"$5}')
    IFS='|' read -r TOTAL USADO LIBRE PERC <<< "$DISCO_INFO"
    
    local info_str=" TOTAL: $TOTAL │ USADO: $USADO │ LIBRE: $LIBRE │ UTILIZADO: $PERC "
    local ancho=${#info_str}

    echo -e "\n  ${BG_MAGENTA}${FG_BLACK}  ESTADO DEL ALMACENAMIENTO  ${NC}"
    
    echo -ne "  ${MAGENTA}┌"
    printf '%.0s─' $(seq 1 $ancho)
    echo -e "┐${NC}"
    
    echo -e "  ${MAGENTA}│${NC}${BLANCO}${info_str}${NC}${MAGENTA}│${NC}"
    
    echo -ne "  ${MAGENTA}└"
    printf '%.0s─' $(seq 1 $ancho)
    echo -e "┘${NC}"
}

# --- BUCLE PRINCIPAL ---
while true; do
    dibujar_banner
    
    echo -e "\n  ${BLANCO}🚀 PANEL DE CONTROL: LITTLE UPDATE TOOL${NC}"
    separador
    echo -e "    ${CYAN}[1]${NC}  📡 ${VERDE}Sincronizar${NC} Repositorios       ${GRIS}» apt update${NC}"
    echo -e "    ${CYAN}[2]${NC}  ⚡ ${VERDE}Actualizar${NC} Paquetes            ${GRIS}» apt upgrade${NC}"
    echo -e "    ${CYAN}[3]${NC}  🛠️  ${AMARILLO}Pack Estándar${NC}                  ${GRIS}» update && upgrade -y${NC}"
    echo -e "    ${CYAN}[4]${NC}  💎 ${MAGENTA}KALI FULL UPGRADE${NC}              ${GRIS}» full-upgrade -y${NC}"
    echo -e "    ${CYAN}[5]${NC}  🔧 ${ROJO}Reparar Paquetes Rotos${NC}         ${GRIS}» dpkg --configure${NC}"
    echo -e "    ${CYAN}[6]${NC}  🧼 ${CYAN}Limpieza Profunda${NC}              ${GRIS}» autoremove & clean${NC}"
    echo -e "    ${CYAN}[7]${NC}  💾 ${BLANCO}Ver Almacenamiento${NC}             ${GRIS}» df -h${NC}"
    echo -e "    ${CYAN}[8]${NC}  👤 ${BLANCO}Credenciales${NC}                   ${GRIS}» Info Desarrollador${NC}"
    echo -e "    ${ROJO}[9]  ❌ Finalizar y Salir${NC}              ${GRIS}» exit${NC}"
    separador

    echo -n -e "\n  ${MAGENTA}LITTLE_TOOL${NC}${BLANCO}@KALI${NC}${CYAN}:${NC}${AMARILLO}#${NC} "
    read opcion

    case $opcion in
        1)
            echo -e "\n${CYAN}  [i] BUSCANDO ACTUALIZACIONES...${NC}"
            sudo apt update
            echo -e "\n${VERDE}  [✔] ¡Lista de paquetes actualizada!${NC}"
            read -p "  Presiona ENTER para volver..."
            ;;
        2)
            echo -e "\n${CYAN}  [i] INSTALANDO MEJORAS...${NC}"
            sudo apt upgrade
            echo -e "\n${VERDE}  [✔] Paquetes actualizados correctamente.${NC}"
            read -p "  Presiona ENTER para volver..."
            ;;
        3)
            echo -e "\n${AMARILLO}  [⚡] INICIANDO MANTENIMIENTO AUTOMÁTICO...${NC}"
            espera_visual "Buscando cambios"
            sudo apt update && sudo apt upgrade -y
            echo -e "\n${VERDE}  [✔] Proceso automático completado.${NC}"
            read -p "  Presiona ENTER para volver..."
            ;;
        4)
            echo -e "\n${MAGENTA}  [⚡] EJECUTANDO ACTUALIZACIÓN TOTAL...${NC}"
            sudo apt update && sudo apt full-upgrade -y
            echo -e "\n${VERDE}  [✔] Sistema Kali actualizado al máximo nivel.${NC}"
            read -p "  Presiona ENTER para volver..."
            ;;
        5)
            echo -e "\n${ROJO}  [🛠️] MODO REPARACIÓN ACTIVADO...${NC}"
            espera_visual "Configurando paquetes"
            sudo dpkg --configure -a
            sudo apt install -f -y
            echo -e "\n${VERDE}  [✔] Si había errores, han sido corregidos.${NC}"
            read -p "  Presiona ENTER para volver..."
            ;;
        6)
            echo -e "\n${CYAN}  [🧹] INICIANDO LIMPIEZA PROFUNDA...${NC}"
            espera_visual "Borrando caché"
            sudo apt autoclean && sudo apt clean
            espera_visual "Removiendo huérfanos"
            sudo apt autoremove -y
            echo -e "\n${VERDE}  [✔] ¡Sistema optimizado!${NC}"
            read -p "  Presiona ENTER para volver..."
            ;;
        7)
            mostrar_espacio
            read -p "  Presiona ENTER para volver..."
            ;;
        8)
            clear
            echo -e "${MAGENTA}"
            echo -e "  ██╗     ██╗   ██╗████████╗"
            echo -e "  ██║     ██║   ██║╚══██╔══╝"
            echo -e "  ██║     ██║   ██║   ██║   "
            echo -e "  ██║     ██║   ██║   ██║   "
            echo -e "  ███████╗╚██████╔╝   ██║   "
            echo -e "  ╚══════╝ ╚═════╝    ╚═╝   "
            echo -e "${NC}"

            echo -e "  ${CYAN}┏━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┓${NC}"
            echo -e "  ${CYAN}┃${NC} ${BLANCO}>> INFO DEL DESARROLLADOR${NC}                                   ${CYAN}┃${NC}"
            echo -e "  ${CYAN}┗━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━┛${NC}"
            echo -e ""
            echo -e "  ${BLANCO}AUTOR:     ${MAGENTA}@Ismael.1509${NC}"
            echo -e "  ${BLANCO}VERSIÓN:   ${VERDE}5.0.0 Pro Edition${NC}"
            echo -e "  ${BLANCO}ACADEMIA:  ${AMARILLO}IFPS Puenteuropa - SMR1${NC}"
            echo -e "  ${BLANCO}AÑO:       ${CYAN}2025/2026${NC}"
            echo -e ""
            echo -e "  ${CYAN}Este script ha sido diseñado para mantenimiento de sistemas Linux.${NC}"
            echo -e ""
            read -p "  Presione Enter para volver..."
            ;;
        9)
            echo -e "\n${B}────────────────────────────────────────────────────────────${NC}"
            echo -e " ${V}👋 Little Update-Tool v5 finalizada con éxito.${NC}"
            echo -e " ${W}¡Buen trabajo, $USUARIO!${NC}"
            echo -e "${B}────────────────────────────────────────────────────────────${NC}"
            sleep 1.2
            exit 0
            ;;
        *)
            echo -e "\n${ROJO}  [!] Selección inválida.${NC}"
            sleep 1.5
            ;;
    esac
done
