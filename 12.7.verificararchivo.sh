#!/bin/bash

echo -e "Nombre y Apellido: Pablo Andrés Fernández Barriga \nDescripción: Función para verificar archivo"
 
if [ -f "$1" ]; then
    echo "$1 es un archivo de pablofernandez"
elif [ -d "$1" ]; then
    echo "$1 es un directorio de pablofernandez"
else
    echo "$1 no existe o no se reconoce"
fi
