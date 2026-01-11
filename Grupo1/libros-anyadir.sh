BD="bdlibros.txt"

read -p "Título del libro: " titulo
read -p "Año de publicación: " anio
read -p "Editorial: " editorial

echo "Elige un género:"
echo "1) Novela"
echo "2) Poesía"
echo "3) Teatro"
echo "4) Ensayo"
echo "5) Ciencia ficción"

read -p "Introduce el número del género: " opcion

case $opcion in
    1) genero="Novela" ;;
    2) genero="Poesía" ;;
    3) genero="Teatro" ;;
    4) genero="Ensayo" ;;
    5) genero="Ciencia ficción" ;;
    *) echo "Opción inválida. Saliendo..."; exit 1 ;;
esac

echo "$titulo | $anio | $editorial | $genero" >> "$BD"

echo "Libro añadido correctamente a $BD"