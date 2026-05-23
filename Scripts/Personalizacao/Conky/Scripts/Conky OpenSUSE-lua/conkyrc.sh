#!/bin/bash

diretorio_Padrao="/home/mint/Personalizacao"

Diretorio_Executar=`cat "$diretorio_Padrao/Conky/Executar_Diretorio"`

if [ `whoami` = "root" ] 
then
	padrao_Diretorio="/`whoami`"
else
	padrao_Diretorio="/home/`whoami`"
fi

nomeProcesso="conky.sh"
Processo=`ps -e | grep "$nomeProcesso" | grep -v grep | /usr/bin/awk {print } | cut -b 1-"${#nomeProcesso}"`
if [ "$Processo" != "" ]
then
	killall -e "$Processo"
fi

rm -r "$padrao_Diretorio/.conky"
rm -r "$padrao_Diretorio/.lua"
mkdir "$padrao_Diretorio/.conky"
mkdir "$padrao_Diretorio/.lua"
cp -a "$diretorio_Padrao/Conky/$Diretorio_Executar/.conky" "$padrao_Diretorio"
cp -a "$diretorio_Padrao/Conky/$Diretorio_Executar/.lua" "$padrao_Diretorio"
chmod +x "$padrao_Diretorio/.conky/conkyrc"
conky -c "$padrao_Diretorio/.conky/conkyrc"
