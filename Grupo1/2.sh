while true; do
    read -p "Introduce un numero mayor a 0: " numero
    if [ "$numero" -gt 0 ]; then
        if [ $((numero % 2)) -eq 0 ]; then
            echo "El numero $numero es par"
        else
            echo "El numero $numero es impar"
        fi
        break
    else
        echo "Numero incorrecto, intetalo de nuevo."
    fi
done