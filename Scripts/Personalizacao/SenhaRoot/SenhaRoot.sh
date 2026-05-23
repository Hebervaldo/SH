#!/bin/bash

FROOT=`id | grep "uid=" | gawk '{print $1}' | cut -d "(" -f1 | sed 's/uid=//g'`
if [ $FROOT -ne 0 ]
then 
	echo "Por favor execute o script como usuario root (Administrador)."
else
	usuario="mint"
	echo "Especifique, logo abaixo, a senha para o usuario root (Administrador):"
	read senha
	(sleep 0; echo "$senha"; sleep 0; echo "$senha") | passwd $usuario
fi
