#!/bin/bash

echo -e "Nombre y Apellido: Pablo Andrés Fernández Barriga \nDescripción: Verificación de archivo simple"
 
if [ -f "$1" ]; then
    echo "$1 es un archivo de pablofernandez"
else
    echo "$1 no es un archivo de pablofernandez"
fi
