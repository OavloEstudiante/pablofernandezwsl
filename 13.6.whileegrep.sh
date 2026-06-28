#!/bin/bash

echo -e "Nombre y Apellido: Pablo Andrés Fernández Barriga \nDescripción: Buscador de cuentas y usuarios reales del sistema."

c="n"
while [ $c != "exit" ]; do
    read -p "usuario? " c
    egrep -n "^$c" /etc/passwd
    cant=`egrep -c ^$c /etc/passwd`
    echo "hay $cant usuarios que empiezan con $c"
done
