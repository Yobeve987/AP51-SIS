if [ $# -ne 1 ]; then
    echo "Uso: $0 <numero_mayor_que_0>"
    exit 1
fi

valor=$1

if ! [[ "$valor" =~ ^[0-9]+$ ]] || [ "$valor" -le 0 ]; then
    echo "Error: el argumento debe ser un número mayor que 0."
    echo "Uso: $0  tiene que ser un numero mayor que 0"
    exit 1
fi

for ((i=0; i<=valor; i++)); do
    echo "$i"
done
