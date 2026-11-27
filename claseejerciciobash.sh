#!/bin/bash

while true
do
	echo "====== GESTOR DE ARCHIVOS ======"
	echo "1. Crear ficheros"
	echo "2. Añadir notas "
	echo "3. Mostrar nota "
	echo "4. Buscar palabra"
	echo "5. Salir"

	read opcion

	case $opcion in
	    1)
		echo "¿Que nombre llevará el fichero?"
		read nombre

		touch "$nombre.txt"

		echo "Fichero creado correctamente"
		;;
	     2)
	       echo "Nombre del fichero:"
		read fichero

		if [[ -f "$fichero.txt" ]]
		then
			echo "Nombre de la asignatura:"
			read asignatura

			echo "Tema asignatura"
			read temaAsignatura

			echo "Nota Asignatura"
			read notaAsignatura

			echo "$asignatura $temaAsignatura $nota" >> "$fichero.txt"

			echo "Nota añadida correctamente"
		else
			echo "El fichero no existe"
		fi
			;;

		3)
			echo "Nombre del fichero:"
			read fichero
			if [[ -f "$fichero.txt" ]]
			then
				cat "$fichero.txt"
			else
				echo "El fichero no existe"
			fi
				;;
		4)
			echo "¿Que palabra quieres buscar?"
			read palabraBusqueda


			grep -r "$palabraBusqueda" *.txt
			;;
		5)
			echo "Saliendo..."
			break;;


		*)
			echo "Opción incorrecta"
			;;

esac
done
