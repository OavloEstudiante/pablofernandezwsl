#!/bin/bash

echo -e "Nombre y Apellido: Pablo Andrés Fernández Barriga \nDescripción: Cálculo de Pitagoras"
 
a_cuadrado=$(( $1 ** 2 ))
b_cuadrado=$(( $2 ** 2 ))
 
suma=$(( a_cuadrado + b_cuadrado ))
 
hipotenusa=$(echo "scale=2; sqrt($suma)" | bc)
 
echo "Para los catetos $1 y $2, la hipotenusa es: $hipotenusa"
