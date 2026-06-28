#!/bin/bash

echo -e "Nombre y Apellido: Pablo Andrés Fernández Barriga \nDescripción: Taller de funciones integradas"

suma () {
    cant=$(( $a + $b ))
    echo "La suma de $a con $b es: $cant"
}
 
resta () {
    pablo_resta=$(( $a - $b ))
    return $pablo_resta
}
 
read -p "Ingrese dos números a sumar: " a b
suma
 
echo "" # Salto de línea estético
 
read -p "Ingrese dos números a restar: " a b
resta
echo "La resta de $a con $b es: $?"
 
exit 0
