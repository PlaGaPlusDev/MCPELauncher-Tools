#!/bin/bash

carpeta="$HOME/.var/app/com.mcpelauncher.MCPELauncher/data/mcpelauncher/versions/current"
carpeta2="$HOME/.var/app/com.mcpelauncher.MCPELauncher/data/mcpelauncher/games/com.mojang/minecraftpe"
ROJO='\033[0;31m'
VERDE='\033[0;32m'
BLANCO='\033[1;37m'
AMARILLO='\033[1;33m'

clear
echo -e "${AMARILLO}Bienvenido a las herramientas para MCPELauncher (CC-MC FLATPAK) by@PlaGaPlus ver0.2"
echo -e "${BLANCO}"
echo "Escriba el numero de la opcion:"
echo ""
opciones=("Opcion 1 - Mover y eliminar la version actual de MCPELauncher" "Opcion 2 - Desactivar Shader Vibrant Visuals")
select opt in "${opciones[@]}"
    do
        case $REPLY in
        1)
            clear
            echo -e "${AMARILLO}Desea mover y remover la version actual? (SUS MUNDOS Y CONFIGURACIONES ESTARAN INTACTAS)"
                echo -e "${BLANCO}"
                opciones2=("1 - Eliminar" "2 - Cancelar")
                select opt in "${opciones2[@]}"
                do
                    case $REPLY in
                        1)
                            echo -e "${AMARILLO}Eliminando version actual"
                            echo ""
                            cd $HOME
                            mkdir "MCPELauncher-OLD"
                            mv "$carpeta" "$HOME/MCPELauncher-OLD"
                            echo -e "${AMARILLO}La version vieja se movio a su directorio HOME en la carpeta ${VERDE}MCPELauncher-OLD"
                            echo ""
                            echo -e "{$BLANCO}Ya puede instalar la nueva APK ;)"
                            ;;
                        2)
                            echo -e "${ROJO}Cancelando..."
                            break
                            ;;
                        *)
                            echo "${ROJO}Opcion invalida..."
                            break
                            ;;
                        esac
                        break
                    done
                    ;;
        2)
            clear
            if command -v sed &> /dev/null; then
                echo -e "${VERDE}SED si esta instalado..."
                echo ""
                if [ -d "$carpeta2" ]; then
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
            echo -e "${ROJO}SED no esta instalado..."
            echo -e "${BLANCO}Por favor instale sed del repositorio de su distro e intente de nuevo..."
            fi
            ;;
        *)
            echo -e "${ROJO}Opcion invalida..."
            break
            ;;
        esac
        break
    done
