dias=("Lunes" "Martes" "Miércoles" "Jueves" "Viernes" "Sábado" "Domingo")

while true; do
    read -p "Introduce un día del mes (1-30): " dia

    if [[ "$dia" =~ ^[0-9]+$ ]] && [ "$dia" -ge 1 ] && [ "$dia" -le 30 ]; then
    
        indice=$(( (dia - 1) % 7 ))
        echo "El día $dia corresponde a: ${dias[$indice]}"
        break
    else
        echo "Valor incorrecto. Debes introducir un número entre 1 y 30."
    fi
done