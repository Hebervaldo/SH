#!/bin/bash

diretorio_Padrao="/home/mint/Personalizacao"

chmod +x "$diretorio_Padrao/Aplicativos/Notificacao_AptGet.py"
"$diretorio_Padrao/Aplicativos/Notificacao_AptGet.py"

Arquitetura=`file /bin/bash | cut -d" " -f3`
diretorio_Padrao="/home/mint/Personalizacao"
diretorio_AptGet="$diretorio_Padrao/AptGet"
diretorio_Dkpg="$diretorio_Padrao/Dkpg"
diretorioVarCacheAptArchives="/var/cache/apt/archives"

for elemento in `cat "$diretorio_AptGet/Lista_AptGet"`; do
	case $elemento in
		update) `apt-get update -y` ;;
		upgrade) `apt-get upgrade -y` ;;
		*) `apt-get remove $elemento -y` `apt-get install $elemento -y`
	esac

	if [ ! -e $diretorio_Dkpg ]
	then
		mkdir $diretorio_Dkpg
	fi
	if [ ! -e "$diretorio_Dkpg/$Arquitetura" ]
	then
		mkdir "$diretorio_Dkpg/$Arquitetura"
	fi
	mkdir "$diretorio_Dkpg/$Arquitetura/$elemento"	

	cd "$diretorioVarCacheAptArchives"

	for arquivo in *.deb; do
		sudo mv -f "$diretorioVarCacheAptArchives/$arquivo" "$diretorio_Dkpg/$Arquitetura/$elemento/"
	done
done
