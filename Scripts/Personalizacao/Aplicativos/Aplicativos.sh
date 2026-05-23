#!/bin/bash

diretorio_Padrao="/home/mint/Personalizacao"

chmod +x "$diretorio_Padrao/Aplicativos/Notificacao_Aplicativos.py"
"$diretorio_Padrao/Aplicativos/Notificacao_Aplicativos.py"

# Recomendacoes: Este arquivo devera ser mantido em uma pasta de nivel hierarquico superior as pastas Dkpg.
# Declaracao de variaveis:

Arquitetura=`file /bin/bash | cut -d" " -f3`
diretorio_Padrao="/home/mint/Personalizacao"
diretorio_Origem_Dkpg="$diretorio_Padrao/Dkpg/$Arquitetura"

if [ `whoami` = "root" ] 
then
	diretorio_Destino_Dkpg="/`whoami`/Dkpg"
else
	diretorio_Destino_Dkpg="/home/`whoami`/Dkpg"
fi

# Rotina que executa a instalacao dos arquivos que estao no diretorio Dkpg.
# Seleciona o diretorio armazenado na variavel [$diretorio_Origem_Dkpg].
cd "$diretorio_Origem_Dkpg"

# O primeiro laco verifica quais sao os diretorios que estao armazenados na pasta que esta na variavel [diretorio_Origem_Dkpg].
for diretorio in *; do
	# Verifica se o diretorio armazenado na variavel [diretorio_Destino_Dkpg] existe, caso contrario o diretorio e criado.
	if [ ! -e $diretorio_Destino_Dkpg ]
	then
		# Cria o diretorio armazenado na variavel [diretorio_Destino_Dkpg]
		mkdir $diretorio_Destino_Dkpg
		cd $diretorio_Destino_Dkpg
		mkdir "$diretorio_Destino_Dkpg/$Arquitetura"
	fi
	cd "$diretorio_Origem_Dkpg/$diretorio"
	# O segundo laco verifica e executa os arquivos debian que estao guardados nos sub-diretorios.
	for arquivo in *.deb; do
		# Cria o diretorio que esta na na concatenacao das variaveis [$diretorio_Destino_Dkpg] e [$diretorio].
		mkdir "$diretorio_Destino_Dkpg/$Arquitetura/$diretorio"			
		# Copia o arquivo da pasta de origem para a de destino.
		cp -a $diretorio_Origem_Dkpg/$diretorio/$arquivo $diretorio_Destino_Dkpg/$Arquitetura/$diretorio/$arquivo
		# Instalacao do arquivo *.deb.
 		dpkg -i --force-all $diretorio_Destino_Dkpg/$Arquitetura/$diretorio/$arquivo -y
		# Deleta o arquivo na pasta de destino, para economia de espaco.
		rm -r "$diretorio_Destino_Dkpg/$Arquitetura/$diretorio"
		# Seleciona a pasta anterior para dar continuidade a execucao feita pelo primeiro laco.
	done
	cd "$diretorio_Origem_Dkpg"
done

# Remove o diretorio que esta na variavel [$diretorio_Destino_Dkpg]. 
rm -r "$diretorio_Destino_Dkpg/$Arquitetura"
rm -r "$diretorio_Destino_Dkpg"
