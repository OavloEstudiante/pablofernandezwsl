#!/bin/bash

echo -e "Nombre y Apellido: Pablo Andrés Fernández Barriga \nDescripción: Lista bastantes archivos de /etc"

for var in `ls /etc/`
do echo $var
done
