if [ $# -lt 1 ] || [ $# -gt 2 ]; then
    echo "Uso: micat [-r] <ruta_fichero>"
    exit 1
fi

if [ "$1" = "-r" ]; then
    if [ $# -ne 2 ]; then
        echo "Uso: micat [-r] <ruta_fichero>"
        exit 1
    fi
    fichero=$2
    reverse=true
else
    fichero=$1
    reverse=false
fi

if [ ! -f "$fichero" ]; then
    echo "El fichero '$fichero' no existe."
    exit 1
fi

if [ "$reverse" = true ]; then
    tac "$fichero" 
else
    cat "$fichero"
fi