#!/bin/bash

echo -e "Nombre y Apellido: Pablo Andrés Fernández Barriga \nDescripción: Juego de adivinar el número del 1 al 10"

jugar_de_nuevo="s"

while [ "$jugar_de_nuevo" == "s" ] || [ -z "$jugar_de_nuevo" ]; do
    clear
    echo "========================================================="
    echo "    ¡BIENVENIDO AL JUEGO DE AZAR DE PABLO FERNÁNDEZ!    "
    echo "========================================================="
    echo "Tienes 3 oportunidades para adivinar un número del 1 al 10."
    echo ""
    numero_secreto=$(( (RANDOM % 10) + 1 ))
    intento=1
    gano=0
    while [ $intento -le 3 ]; do
        read -p "Intento #$intento - Digita tu número: " numero_usuario       
        if [ "$numero_usuario" -eq "$numero_secreto" ]; then
            echo "¡Felicidades Pablo! Adivinaste el número secreto ($numero_secreto)."
            gano=1
            break  # Rompe el bucle de intentos si gana
        elif [ "$numero_usuario" -lt "$numero_secreto" ]; then
            echo "El número secreto es MAYOR."
        else
            echo "El número secreto es MENOR."
        fi
        echo "--------------------------------------------------------"
        ((intento++))
    done
    if [ $gano -eq 0 ]; then
        echo ""
        echo "¡Se agotaron tus oportunidades! El número secreto era: $numero_secreto"
    fi
    echo ""
    read -p "¿Deseas jugar una nueva partida? [s]/n: " jugar_de_nuevo
done
echo ""
echo "¡Gracias por jugar! Fin del programa de pablofernandez."
exit 0
