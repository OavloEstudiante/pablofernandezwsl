#!/bin/bash

echo -e "Nombre y Apellido: Pablo Andrés Fernández Barriga \nDescripción: Menú que dice si te toca votar obligatoriamente."

echo "Cuál es su edad?"
select age in 0-15 16-17 18-64 65+ salir
do
    case $age in
        0-15)
            echo "no vota"
            ;;
        16-17)
            echo "voto voluntario"
            ;;
        18-64)
            echo "voto obligatorio"
            ;;
        65+)
            echo "voto voluntario"
            ;;
        *)
            break
            ;;
    esac
done
