#!/bin/bash

echo -e "Nombre y Apellido: Pablo Andrés Fernández Barriga \nDescripción: Despliega un menú de sistemas operativos."

echo "Cual Sistema Operativo te gusta?"
select os in Linux BSD ninguno
do

echo "Hola UDLA"
    echo "te gusta $os"
    break
done
