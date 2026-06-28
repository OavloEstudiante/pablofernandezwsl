#!/bin/bash

echo -e "Nombre y Apellido: Pablo Andrés Fernández Barriga \nDescripción: Cuenta del 0 al 10."

echo -e "saludos a \ntodos"
i=0
while [ $i -le 10 ]
do
    echo $i
    ((i++))
done
