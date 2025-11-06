#!/bin/bash

carpeta="$HOME/.var/app/com.mcpelauncher.MCPELauncher/data/mcpelauncher/games/com.mojang/minecraftpe"
ROJO='\033[0;31m'
VERDE='\033[0;32m'
BLANCO='\033[1;37m'
AMARILLO='\033[1;33m'

echo -e "${AMARILLO}Desactivador de Vibrant Visual MCPELauncher(CC-MC FLATPAK) by@PlaGaPlus"
echo ""
if command -v sed &> /dev/null; then
    echo -e "${VERDE}sed SI esta instalado..."
    echo ""
        if [ -d "$carpeta" ]; then
            echo -e "${BLANCO}La carpeta esta disponible..."
            echo ""
            echo "Modificando..."
            sed -i 's/graphics_mode:2/graphics_mode:0/g' $HOME/.var/app/com.mcpelauncher.MCPELauncher/data/mcpelauncher/games/com.mojang/minecraftpe/options.txt
            echo ""
            echo -e "${VERDE}Se ha desactivado el shader correctamente ya puede disfrutar ;)"
        else
            echo -e "${ROJO}Esta seguro de que esta instalado?"
            echo ""
            echo -e "${ROJO}Por favor instale de nuevo el MCPELauncher con un APK x86_64 e intente de nuevo..."
        fi
else
    echo -e "${ROJO}sed NO esta instalado..."
    echo -e "${BLANCO}Por favor instale sed del repositorio de su distro e intente de nuevo..."
fi
