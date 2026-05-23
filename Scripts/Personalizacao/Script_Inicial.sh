#!/bin/bash

# Recomendacoes: Este arquivo devera ser mantido em uma pasta de nivel hierarquico superior as pastas Dkpg, Conky.
# Declaracao de variaveis:

diretorio_Padrao=`pwd`
usuario="$1"
modo="$2"

if [ "$usuario" = '' ]
then
	usuario="$USER"
fi

###########################################################################################################################################################

# Seta a senha do usuario root (Administrador) para senha especificada.

mkdir "$diretorio_Padrao/HostName"

rm "$diretorio_Padrao/HostName/HostName.sh" -f

echo '#!/bin/bash

echo "Especifique, logo abaixo, o novo hostname da maquina:"
read novohostname
velhohostname=`cat "/etc/hostname"` 
sed -i "s/$velhohostname/$novohostname/g" "/etc/hostname"
sed -i "s/$velhohostname/$novohostname/g" "/etc/hosts"' > "$diretorio_Padrao/HostName/HostName.sh"

chmod +x "$diretorio_Padrao/HostName/HostName.sh"

# sh "$diretorio_Padrao/HostName/HostName.sh"

###########################################################################################################################################################

mkdir "$diretorio_Padrao/SenhaRoot"

rm "$diretorio_Padrao/SenhaRoot/SenhaRoot.sh" -f

echo '#!/bin/bash

FROOT=`id | grep "uid=" | gawk '\''{print $1}'\'' | cut -d "(" -f1 | sed '\''s/uid=//g'\''`
if [ $FROOT -ne 0 ]
then 
	echo "Por favor execute o script como usuario root (Administrador)."
else
	usuario="'$usuario'"
	echo "Especifique, logo abaixo, a senha para o usuario root (Administrador):"
	read senha
	(sleep 0; echo "$senha"; sleep 0; echo "$senha") | passwd $usuario
fi' > "$diretorio_Padrao/SenhaRoot/SenhaRoot.sh"

chmod +x "$diretorio_Padrao/SenhaRoot/SenhaRoot.sh"

# sh "$diretorio_Padrao/SenhaRoot/SenhaRoot.sh"

###########################################################################################################################################################

mkdir "$diretorio_Padrao/CairoDock"

###########################################################################################################################################################

mkdir "$diretorio_Padrao/Conky"

rm "$diretorio_Padrao/Conky/Executar_Diretorio" -f

echo 'Scripts/Conky Personalizado' > "$diretorio_Padrao/Conky/Executar_Diretorio"

###########################################################################################################################################################

mkdir "$diretorio_Padrao/AptGet"

rm "$diretorio_Padrao/AptGet/Notificacao_AptGet.py" -f

echo '#!/usr/bin/python
# -*- coding: utf-8 -*-
# Nome do arquivo: Notificacao_AptGet.py

import dbus
icon = "'$diretorio_Padrao/AptGet/AptGet.sh'"
title = "Aplicativos"
text = "Baixando os arquvivos via apt-get e copiando-os para o diretorio Dkpg."
 
bus = dbus.SessionBus()
obj = bus.get_object("org.freedesktop.Notifications", 
                    "/org/freedesktop/Notifications")
dbus_notify = dbus.Interface(obj, "org.freedesktop.Notifications")
dbus_notify.Notify("notify", 0, icon, title, text, "", {}, 4000) ' > "$diretorio_Padrao/AptGet/Notificacao_AptGet.py"

chmod +x "$diretorio_Padrao/AptGet/Notificacao_AptGet.py" 

# sh "$diretorio_Padrao/AptGet/Notificacao_AptGet.py"

###########################################################################################################################################################

mkdir "$diretorio_Padrao/Aplicativos"

rm "$diretorio_Padrao/Aplicativos/Notificacao_Aplicativos.py" -f

echo '#!/usr/bin/python
# -*- coding: utf-8 -*-
# Nome do arquivo: Notificacao_Aplicativos.py

import dbus
icon = "'$diretorio_Padrao/Aplicativos/Aplicativos.sh'"
title = "Aplicativos"
text = "Instalando os arquivos que estao contidos no diretorio Dkpg."
 
bus = dbus.SessionBus()
obj = bus.get_object("org.freedesktop.Notifications", 
                    "/org/freedesktop/Notifications")
dbus_notify = dbus.Interface(obj, "org.freedesktop.Notifications")
dbus_notify.Notify("notify", 0, icon, title, text, "", {}, 4000) ' > "$diretorio_Padrao/Aplicativos/Notificacao_Aplicativos.py"

chmod +x "$diretorio_Padrao/Aplicativos/Notificacao_Aplicativos.py" 

# sh "$diretorio_Padrao/Aplicativos/Notificacao_Aplicativos.py"

###########################################################################################################################################################

mkdir "$diretorio_Padrao/Conky"

rm "$diretorio_Padrao/Conky/Notificacao_Conky.py" -f

echo '#!/usr/bin/python
# -*- coding: utf-8 -*-
# Nome do arquivo: Notificacao_Conky.py

import dbus
icon = "'$diretorio_Padrao/Conky/Conky.sh'"
title = "Conky"
text = "Executando o Monitor de Desempenho e Processos."
 
bus = dbus.SessionBus()
obj = bus.get_object("org.freedesktop.Notifications", 
                    "/org/freedesktop/Notifications")
dbus_notify = dbus.Interface(obj, "org.freedesktop.Notifications")
dbus_notify.Notify("notify", 0, icon, title, text, "", {}, 4000) ' > "$diretorio_Padrao/Conky/Notificacao_Conky.py"

chmod +x "$diretorio_Padrao/Conky/Notificacao_Conky.py" 

# sh "$diretorio_Padrao/Conky/Notificacao_Conky.py"

###########################################################################################################################################################

mkdir "$diretorio_Padrao/Montador"

rm "$diretorio_Padrao/Montador/Notificacao_Montador.py" -f

echo '#!/usr/bin/python
# -*- coding: utf-8 -*-
# Nome do arquivo: Notificacao_Montador.py

import dbus
icon = "'$diretorio_Padrao/Montador/Montador.sh'"
title = "Montador"
text = "Montando dispositivos de armazenamento."
 
bus = dbus.SessionBus()
obj = bus.get_object("org.freedesktop.Notifications", 
                    "/org/freedesktop/Notifications")
dbus_notify = dbus.Interface(obj, "org.freedesktop.Notifications")
dbus_notify.Notify("notify", 0, icon, title, text, "", {}, 4000)' > "$diretorio_Padrao/Montador/Notificacao_Montador.py"

chmod +x "$diretorio_Padrao/Montador/Notificacao_Montador.py" 

# sh "$diretorio_Padrao/Montador/Notificacao_Montador.py"

###########################################################################################################################################################

mkdir "$diretorio_Padrao/Wiimote"

rm "$diretorio_Padrao/Wiimote/Wiimote_Montador.py" -f

echo '#!/usr/bin/python
# -*- coding: utf-8 -*-
# Nome do arquivo: Notificacao_Montador.py

import dbus
icon = "'$diretorio_Padrao/Wiimote/Wiimote.sh'"
title = "Wiimote"
text = "Favor pressionar os botoes 1 + 2 para utilizar o Wiimote."
 
bus = dbus.SessionBus()
obj = bus.get_object("org.freedesktop.Notifications", 
                    "/org/freedesktop/Notifications")
dbus_notify = dbus.Interface(obj, "org.freedesktop.Notifications")
dbus_notify.Notify("notify", 0, icon, title, text, "", {}, 4000)' > "$diretorio_Padrao/Wiimote/Notificacao_Wiimote.py"

chmod +x "$diretorio_Padrao/Montador/Notificacao_Wiimote.py" 

# sh "$diretorio_Padrao/Montador/Notificacao_Wiimote.py"

###########################################################################################################################################################

# Cria o diretorio AptGet
mkdir "$diretorio_Padrao/AptGet"

rm "$diretorio_Padrao/AptGet/Lista_AptGet" -f

# Cria o arquivo com script de instalacao dos aplicativos no diretorio Dkpg
cat >"$diretorio_Padrao/AptGet/Lista_AptGet" <<"EOF"
cairo-dock
chntpw
chromium-browser
conky-all
dcfldd
libncurses5-dev
opera
testdisk
virtualbox-4.3
wminput
update
upgrade
EOF

###########################################################################################################################################################

# Cria o diretorio AptGet
mkdir "$diretorio_Padrao/AptGet"

rm "$diretorio_Padrao/AptGet/AptGet.sh" -f

# Cria o arquivo com script de download dos aplicativos no apt-get e copia para o diretorio do Dkpg
echo '#!/bin/bash

diretorio_Padrao="'$diretorio_Padrao'"

chmod +x "$diretorio_Padrao/AptGet/Notificacao_AptGet.py"
"$diretorio_Padrao/AptGet/Notificacao_AptGet.py"

Arquitetura=`file /bin/bash | cut -d" " -f3`
diretorio_Padrao="'$diretorio_Padrao'"
diretorio_AptGet="$diretorio_Padrao/AptGet"
diretorio_Dkpg="$diretorio_Padrao/Dkpg"
diretorioVarCacheAptArchives="/var/cache/apt/archives"

apt-get clean -y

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
done' > "$diretorio_Padrao/AptGet/AptGet.sh"

chmod +x "$diretorio_Padrao/AptGet/AptGet.sh"

if [ "$modo" = '1' ]
then
	sudo sh "$diretorio_Padrao/AptGet/AptGet.sh"
fi

###########################################################################################################################################################

# Cria o diretorio Aplicativos
mkdir "$diretorio_Padrao/Aplicativos"

rm "$diretorio_Padrao/Aplicativos/Aplicativos.sh" -f

# Cria o arquivo com script de instalacao dos aplicativos no diretorio Dkpg
echo '#!/bin/bash

diretorio_Padrao="'$diretorio_Padrao'"

chmod +x "$diretorio_Padrao/Aplicativos/Notificacao_Aplicativos.py"
"$diretorio_Padrao/Aplicativos/Notificacao_Aplicativos.py"

# Recomendacoes: Este arquivo devera ser mantido em uma pasta de nivel hierarquico superior as pastas Dkpg.
# Declaracao de variaveis:

Arquitetura=`file /bin/bash | cut -d" " -f3`
diretorio_Padrao="'$diretorio_Padrao'"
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
rm -r "$diretorio_Destino_Dkpg"' > "$diretorio_Padrao/Aplicativos/Aplicativos.sh"

chmod +x "$diretorio_Padrao/Aplicativos/Aplicativos.sh"

if [ "$modo" = '2' ]
then
	sudo sh "$diretorio_Padrao/Aplicativos/Aplicativos.sh"
fi

###########################################################################################################################################################

mkdir "$diretorio_Padrao/Conky"

rm "$diretorio_Padrao/Conky/Conky.sh" -f

# Cria o arquivo com script de configuracao do Conky
echo '#!/bin/bash

diretorio_Padrao="'$diretorio_Padrao'"

chmod +x "$diretorio_Padrao/Conky/Notificacao_Conky.py"
"$diretorio_Padrao/Conky/Notificacao_Conky.py"

mkdir "$diretorio_Padrao/Conky/Scripts"

for diretorio in  "$diretorio_Padrao/Conky/Scripts/Conky Debian-lua" "$diretorio_Padrao/Conky/Scripts/Conky Fedora-lua" "$diretorio_Padrao/Conky/Scripts/Conky Mint-lua" "$diretorio_Padrao/Conky/Scripts/Conky Mint-lua v2" "$diretorio_Padrao/Conky/Scripts/Conky OpenSUSE-lua" "$diretorio_Padrao/Conky/Scripts/Conky Ubuntu-lua"
do
	rm "$diretorio/conkyrc.sh" -f

	echo '\''#!/bin/bash

diretorio_Padrao="'$diretorio_Padrao'"

Diretorio_Executar=`cat "$diretorio_Padrao/Conky/Executar_Diretorio"`

if [ `whoami` = "root" ] 
then
	padrao_Diretorio="/`whoami`"
else
	padrao_Diretorio="/home/`whoami`"
fi

nomeProcesso="conky.sh"
Processo=`ps -e | grep "$nomeProcesso" | grep -v grep | /usr/bin/awk '\''{print $4}'\'' | cut -b 1-"${#nomeProcesso}"`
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
conky -c "$padrao_Diretorio/.conky/conkyrc"'\'' > "$diretorio/conkyrc.sh"

chmod +x "$diretorio/conkyrc.sh" 
done

for diretorio in "$diretorio_Padrao/Conky/Scripts/Conky Personalizado" 
do
	rm "$diretorio/conkyrc.sh" -f

	echo '\''#!/bin/sh

diretorio_Padrao="'$diretorio_Padrao'"

Diretorio_Executar=`cat "$diretorio_Padrao/Conky/Executar_Diretorio"`

if [ `whoami` = "root" ] 
then
	padrao_Diretorio="/`whoami`"
else
	padrao_Diretorio="/home/`whoami`"
fi

nomeProcesso="conky.sh"
Processo=`ps -e | grep "$nomeProcesso" | grep -v grep | /usr/bin/awk '\''{print $4}'\'' | cut -b 1-"${#nomeProcesso}"`
if [ "$Processo" != "" ]
then
	killall -e "$Processo"
fi

rm -r "$padrao_Diretorio/.conky"
rm -r "$padrao_Diretorio/.lua"
mkdir "$padrao_Diretorio/.conky"
cp -a "$diretorio_Padrao/Conky/$Diretorio_Executar/.conky" "$padrao_Diretorio"
chmod +x "$padrao_Diretorio/.conky/conkyrc"
conky -c "$padrao_Diretorio/.conky/conkyrc"
chmod +x "$padrao_Diretorio/.conky/conkyrc_Aux"
conky -c "$padrao_Diretorio/.conky/conkyrc_Aux"'\'' > "$diretorio/conkyrc.sh"

chmod +x "$diretorio/conkyrc.sh" 
done

for diretorio in "$diretorio_Padrao/Conky/Scripts/Conky Red"
do
	rm "$diretorio/conkyrc.sh" -f

	echo '\''#!/bin/bash

diretorio_Padrao="'$diretorio_Padrao'"

Diretorio_Executar=`cat "$diretorio_Padrao/Conky/Executar_Diretorio"`

if [ `whoami` = "root" ] 
then
	padrao_Diretorio="/`whoami`"
else
	padrao_Diretorio="/home/`whoami`"
fi

nomeProcesso="conky.sh"
Processo=`ps -e | grep "$nomeProcesso" | grep -v grep | /usr/bin/awk '\''{print $4}'\'' | cut -b 1-"${#nomeProcesso}"`
if [ "$Processo" != "" ]
then
	killall -e "$Processo"
fi

rm -r "$padrao_Diretorio/.conky"
rm -r "$padrao_Diretorio/.lua"
mkdir "$padrao_Diretorio/.conky"
cp -a "$diretorio_Padrao/Conky/$Diretorio_Executar/.conky" "$padrao_Diretorio"
chmod +x "$padrao_Diretorio/.conky/conkyrc_red"
conky -c "$padrao_Diretorio/.conky/conkyrc_red"'\'' > "$diretorio/conkyrc.sh"

chmod +x "$diretorio/conkyrc.sh" 
done

Diretorio_Executar="`cat $diretorio_Padrao/Conky/Executar_Diretorio`"

sh "$diretorio_Padrao/Conky/$Diretorio_Executar/conkyrc.sh"' > "$diretorio_Padrao/Conky/Conky.sh"

chmod +x "$diretorio_Padrao/Conky/Conky.sh" 

sh "$diretorio_Padrao/Conky/Conky.sh"

###########################################################################################################################################################

mkdir "$diretorio_Padrao/Montador"

rm "$diretorio_Padrao/Montador/Montador.sh" -f

echo '#!/bin/bash

diretorio_Padrao="'$diretorio_Padrao'"
usuario="'$usuario'"

diretorio_Ponto_Montagem="/media/$usuario"

if [ ! -d "/media" ]
then
	mkdir "/media"
fi

valorInferior="1"
valorSuperior="10"

unidadenumero=`ls /dev | grep '\''sd'\'' | sed '\''s/\"//g'\'' | cut -c 3-4`

for unidade in $unidadenumero
do
	numero=`echo $unidade sed '\''s/\"//g'\'' | cut -c 2-2`

	if [ ! -f $numero ]
	then
		diretorioMontado=`cat "/etc/mtab" | /bin/grep "/dev/sd$unidade" | /usr/bin/awk '\''{print $2}'\'' | /bin/sed '\''s/\"//g'\''`

		if [ "$diretorio_Ponto_Montagem/sd$unidade" != "$diretorioMontado" ] && [ "/media/cdrom" != "$diretorioMontado" ]
		then
			if [ "/media/sr0" != "$diretorioMontado" ] && [ "/media/fd0" != "$diretorioMontado" ]
			then
				if [ ! `ls "$diretorio_Ponto_Montagem/sd$unidade"` &> /dev/null ]
				then
					umount -f "/dev/sd$unidade"
					rm "$diretorio_Ponto_Montagem/sd$unidade" -f -d -r
					mkdir "$diretorio_Ponto_Montagem/sd$unidade"

					for ((count=$valorInferior; count<=$valorSuperior; count++))
					do
						expressao=`/sbin/blkid | /bin/grep "/dev/sd$unidade" | /usr/bin/awk '\''{print $'\''"$count"'\''}'\'' | /bin/sed '\''s/\"//g'\'' | egrep '\''UUID'\'' -o`
						if [ "$expressao" = '\''UUID'\'' ]
						then
							posicao="$count"
						fi
					done

					UUID=`/sbin/blkid | /bin/grep "/dev/sd$unidade" | /usr/bin/awk '\''{print $'\''"$posicao"'\''}'\'' | /bin/sed '\''s/\"//g'\'' | cut -c 6-42`

					echo "$UUID" > "$diretorio_Ponto_Montagem/Sd$unidade"

					mount "/dev/sd$unidade" "$diretorio_Ponto_Montagem/sd$unidade"

					if [ -s `ls "/dev/sd$unidade" | grep "/dev/sd$unidade"` ]
					then
						rmdir "$diretorio_Ponto_Montagem/sd$unidade"
						if [ ! -z "$UUID" ]
						then
							rm "$diretorio_Ponto_Montagem/$UUID"
						fi
					fi

					if [ -d "$diretorio_Ponto_Montagem/sd$unidade" ]
					then
						rm "$diretorio_Ponto_Montagem/$UUID"
						ln -s "$diretorio_Ponto_Montagem/sd$unidade/" "$diretorio_Ponto_Montagem/$UUID"
					fi
				fi
			fi
		fi
	fi
done

for unidade in $(ls $diretorio_Ponto_Montagem | grep '\''sd'\'' | sed '\''s/\"//g'\'')
do
	if [ -f $(ls /dev | grep '\''sd'\'' | sed '\''s/\"//g'\'' | grep $unidade) ]
	then
		umount -f "/dev/$unidade"
		unidadeUuid=`echo $unidade | sed '\''s/\"//g'\'' | cut -c 2-4`
		unidadeUuid="S$unidadeUuid"
		deletarUnidadeUuid=`cat $diretorio_Ponto_Montagem/$unidadeUuid`
		
		if [ -f $("$deletarUnidadeUuid") ] 
		then
			rm "$diretorio_Ponto_Montagem/$deletarUnidadeUuid" -f
		fi

		if [ -f $("$unidadeUuid") ] 
		then
			rm "$diretorio_Ponto_Montagem/$unidadeUuid" -f
		fi

		if [ -f $("$unidade") ] 
		then
			rm "$diretorio_Ponto_Montagem/$unidade" -f -d -r
		fi
	fi
done

for unidade in $(ls $diretorio_Ponto_Montagem | grep '\''Sd'\'' | sed '\''s/\"//g'\'')
do
	unidadeAux=`echo $unidade | sed '\''s/\"//g'\'' | cut -c 2-4`
	unidadeAux="s$unidadeAux"
	if [ -f $(ls /dev | grep '\''sd'\'' | sed '\''s/\"//g'\'' | grep "$unidadeAux") ]
	then
		deletarUnidadeUuid=`cat $diretorio_Ponto_Montagem/$unidade`
		if [ -f $("$deletarUnidadeUuid") ]
		then
			rm "$diretorio_Ponto_Montagem/$deletarUnidadeUuid" -f
		fi

		if [ -f $("$unidade") ]
		then
			rm "$diretorio_Ponto_Montagem/$unidade" -f
		fi
	fi
done' > "$diretorio_Padrao/Montador/Montador.sh"

sudo cp "$diretorio_Padrao/Montador/Montador.sh" "/usr/local/sbin/Montador.sh" 

chmod +x "$diretorio_Padrao/Montador/Montador.sh"

sudo chmod +x "/usr/local/sbin/Montador.sh"

###########################################################################################################################################################

echo '#!/bin/bash

export DISPLAY=:0

LOCK="/tmp/Servico_Montador.lock"
LOG="/tmp/Servico_Montador.log"

diretorio_Padrao="'$diretorio_Padrao'"
chmod +x "$diretorio_Padrao/Montador/Notificacao_Montador.py"
"$diretorio_Padrao/Montador/Notificacao_Montador.py"

control_c () 
{
        echo "Finalizando o Servico_Montador."
	rm "$LOCK" 2> "/dev/null"
        exit 0
}
 
trap control_c INT HUP TERM
echo "#########################################" >> "$LOG"
echo "Iniciando o Servico_Montador.sh: `date`" >> "$LOG"

while [ -e "$LOCK" ]
do
	echo "O processo de Montagem dos dispositivos foi iniciado: `date`." >> "$LOG"
	"/usr/local/sbin/Montador.sh"
	echo "O processo de Montagem dos dispositivos foi finalizado: `date`." >> "$LOG"
	sleep 1
done

nomeProcesso="Montador.sh"
Processo=`ps -e | grep "$nomeProcesso" | grep -v grep | /usr/bin/awk '\''{print $4}'\'' | cut -b 1-"${#nomeProcesso}"`
if [ "$Processo" != "" ]
then
	killall -e "$Processo"
fi
exit 0' > "$diretorio_Padrao/Montador/Servico_Montador.sh"

sudo cp "$diretorio_Padrao/Montador/Servico_Montador.sh" "/usr/local/sbin/Servico_Montador.sh" 

chmod +x "$diretorio_Padrao/Montador/Servico_Montador.sh"

sudo chmod +x "/usr/local/sbin/Servico_Montador.sh"

###########################################################################################################################################################

echo '#!/bin/bash
# /etc/init.d/Servico_Montador
# chkconfig: 2345 80 30

LOCK="/tmp/Servico_Montador.lock"

do_start()
{
        if [ ! -e "$LOCK" ]
	then
		echo "Iniciando o Servico_Montador.sh."
		touch "$LOCK"
		"/usr/local/sbin/Servico_Montador.sh" &
	else
                echo "O Servico_Montador.sh ja esta em execucao."
        fi
}

do_stop() 
{
        if [ -e "$LOCK" ]
	then
		echo "Parando o Servico_Montador.sh."
		rm "$LOCK" 2> "/dev/null"
        	exit 0

	else
                echo "O Servico_Montador.sh ja esta parado."
	fi
}

do_restart() 
{
	do_stop
	do_start
}

case "$1" in
        start)
                do_start
                ;;
        stop)
                do_stop
                ;;
        restart)
                do_restart
                ;;
        status)
        	if [ -e "$LOCK" ]
                then
                        echo "O Servico_Montador.sh esta em execucao."
                else
                        echo "O Servico_Montador.sh esta parado."
                fi
                ;;
        *)
                echo "Modo de uso: /etc/init.d/Servico_Montador (start|stop|restart|status)"
                ;;
esac' > "$diretorio_Padrao/Montador/Servico_Montador"

sudo cp "$diretorio_Padrao/Montador/Servico_Montador" "/etc/init.d/Servico_Montador"

sudo update-rc.d -f Servico_Montador remove

chmod +x "$diretorio_Padrao/Montador/Servico_Montador"

sudo chmod +x "/etc/init.d/Servico_Montador"

sudo update-rc.d Servico_Montador defaults

sudo "/etc/init.d/Servico_Montador" start

###########################################################################################################################################################

if [ ! -e "$diretorio_Padrao/VirtualBox" ]
then
	mkdir "$diretorio_Padrao/VirtualBox"
fi

rm "$diretorio_Padrao/VirtualBox/Alterar_Uuuid.sh" -f

echo '#!/bin/bash

sudo VBoxManage internalcommands sethduuid "$1"' > "$diretorio_Padrao/VirtualBox/Alterar_Uuuid.sh"

chmod +x "$diretorio_Padrao/VirtualBox/Alterar_Uuuid.sh"

# sh "$diretorio_Padrao/VirtualBox/Alterar_Uuuid.sh"

###########################################################################################################################################################

if [ ! -e "$diretorio_Padrao/VirtualBox" ]
then
	mkdir "$diretorio_Padrao/VirtualBox"
fi

rm "$diretorio_Padrao/VirtualBox/Correcao_Bug_VirtualBox_Windows_2012_Server.sh" -f

echo '#!/bin/bash

sudo VBoxManage setextradata Windows_2012_Server_R2_64 VBoxInternal/CPUM/CMPXCHG16B 1' > "$diretorio_Padrao/VirtualBox/Correcao_Bug_VirtualBox_Windows_2012_Server.sh"

###########################################################################################################################################################

chmod +x "$diretorio_Padrao/VirtualBox/Correcao_Bug_VirtualBox_Windows_2012_Server.sh"

sh "$diretorio_Padrao/VirtualBox/Correcao_Bug_VirtualBox_Windows_2012_Server.sh"

if [ ! -e "$diretorio_Padrao/VirtualBox" ]
then
	mkdir "$diretorio_Padrao/VirtualBox"
fi

rm "$diretorio_Padrao/VirtualBox/Correcao-VirtualBox-Usb.sh" -f

echo '#!/bin/bash

usuario="'$usuario'"

sudo usermod "$usuario" -a -G vboxusers' > "$diretorio_Padrao/VirtualBox/Correcao-VirtualBox-Usb.sh"

chmod +x "$diretorio_Padrao/VirtualBox/Correcao-VirtualBox-Usb.sh"

sh "$diretorio_Padrao/VirtualBox/Correcao-VirtualBox-Usb.sh"

###########################################################################################################################################################

mkdir "$diretorio_Padrao/Wiimote"

rm "$diretorio_Padrao/Wiimote/Wiimote.sh" -f

echo '#!/bin/sh

diretorio_Padrao="'$diretorio_Padrao'"

chmod +x "$diretorio_Padrao/Wiimote/Notificacao_Wiimote.py"
"$diretorio_Padrao/Wiimote/Notificacao_Wiimote.py"

echo "Voce deverá carregar este script no modo Administrador."

# Carregar o modulo do kernel uinput ao tempo que o boot esta sendo executado.
echo "uinput" >> /etc/modules
# Carregar manualmente o modulo uinput.
modprobe uinput
# Criar um servico (daemon).
cat >/usr/sbin/wminputd <<"EOF"
#!/bin/bash
#read the config file
./etc/wminputd.conf
export DISPLAY=:0

while true
do
        #check if the Orbiter/OrbiterGL is already running!
        if [ "$(pidof OrbiterGL)$(pidof Orbiter)" ]
        then

                #check if the wiimote is already connected
                if [ -z "$(hcitool con|grep $WIIMOTE_BDADDR)" ]
                then
                        PID=$(pidof wminput)
                        if [ "$PID" ]
                        then
                                kill -9 $PID
                        fi
                        #check if WiiMote is in range (prevents spawning devices every 10 secs)
                        if [ "$(hcitool scan|grep $WIIMOTE_BDADDR)" ]
                        then
                                #mouse acceleration, adjust to your liking
                                #see also: "man xset" and/or "xset -h"
#                               xset m 1/2 3
                                wminput -c ir_ptr $WIIMOTE_BDADDR &
                        fi
                fi

       fi

       sleep 5

done

EOF

# Fornecer permissao de execucao ao servico wminputd.
chmod 755 /usr/sbin/wminputd

echo '\''Caso veja este aviso, nao se esqueca de pressionar os botoes 1+2 do wiimote para permitir que o hcitool scan o localize.'\''

# Permitir que o sistema durma por dez segundos para que voce veja o aviso.
sleep 10

# Encontra o MAC do Wiimote.
MAC_Wiimote=`hcitool scan | grep "Nintendo" | grep -v grep | sed -e '\''/^$/D'\'' | cut -c 2-18`

# Cria o arquivo de configuracao do wminputd
touch /etc/wminputd.conf
echo "#this is the config file for the wminputd
#enter the wiimote mac address, you can find it with
#hcitool scan  and then press the red button
#besides the battery'\''s off the wiimote
#Then place the show'\''n mac address as follows
WIIMOTE_BDADDR='\''$MAC_Wiimote'\''" > /etc/wminputd.conf

# Cria o arquivo wminputd no diretorio init.d para que inicie junto ao sistema.
cat >/etc/init.d/wminputd <<"EOF"
#!/bin/sh
# Start/stop the wminputd daemon.
#
### BEGIN INIT INFO
# Provides:          wminputd
# Required-Start:    $syslog $time
# Required-Stop:     $syslog $time
# Default-Start:     2 3 4 5
# Default-Stop:      0 1 6
# Short-Description: mousemodule
# Description:       wminputd
#
#
#
### END INIT INFO


test -f /usr/sbin/wminputd || exit 0
. /lib/lsb/init-functions

case "$1" in
start)  log_daemon_msg "Starting wii-remote mousemodule" "wminputd"
        start-stop-daemon -b --start --quiet --pidfile /var/run/wminputd.pid --name wminputd --startas /usr/sbin/wminputd -- $LSBNAMES
        log_end_msg $?
        ;;
stop)   log_daemon_msg "Stopping wii-mote mousemodule" "wminputd"
        start-stop-daemon --stop --quiet --pidfile /var/run/wminputd.pid --name wminputd
        log_end_msg $?
        ;;
restart) log_daemon_msg "Restarting wii-mote mousemdule" "wminputd"
        start-stop-daemon --stop --retry 5 --quiet --pidfile /var/run/wminputd.pid --name wminputd
        start-stop-daemon -b --start --quiet --pidfile /var/run/wminputd.pid --name wminputd --startas /usr/sbin/wminputd -- $LSBNAMES
        log_end_msg $?
        ;;
*)      log_action_msg "Usage: /etc/init.d/wminputd {start|stop|restart}"
        exit 2
        ;;
esac
exit 0
EOF

# Fornecer permissao de execucao ao servico wminputd na pasta init.d.
chmod 755 /etc/init.d/wminputd

# Atualizar wminputd para os valores padroes.
update-rc.d wminputd defaults

# Iniciar o servico wminputd.
/etc/init.d/wminputd stop

# Alterar o arquivo ir_ptr, para permitir o controle do Wiimote como se fosse um mouse.
cat >/etc/cwiid/wminput/ir_ptr <<"EOF"
#ir_ptr

include buttons
 
#IR pointer 

Plugin.ir_ptr.X = ~ABS_X
Plugin.ir_ptr.Y = ~ABS_Y

#buttons

Wiimote.A               = BTN_LEFT
Wiimote.B               = BTN_RIGHT
Wiimote.Up              = KEY_KATAKANA
Wiimote.Down    = KEY_KPENTER
Wiimote.Left    = KEY_HENKAN
Wiimote.Right   = KEY_MUHENKAN
Wiimote.Minus   = KEY_BACK
Wiimote.Plus    = KEY_FORWARD
Wiimote.Home    = KEY_HOME
Wiimote.1               = KEY_SLASH
Wiimote.2               = KEY_SPACE

#Nunchuk.C              = BTN_LEFT
#Nunchuk.Z              = BTN_RIGHT
#
#Classic.Up             = KEY_UP
#Classic.Down   = KEY_DOWN
#Classic.Left   = KEY_LEFT
#Classic.Right  = KEY_RIGHT
#Classic.Minus  = KEY_BACK
#Classic.Plus   = KEY_FORWARD
#Classic.Home   = KEY_HOME
#Classic.A              = BTN_LEFT
#Classic.B              = BTN_RIGHT
#Classic.X              = 
#Classic.Y              = 
#Classic.ZL             = 
#Classic.ZR             = 
#Classic.L              = 
#Classic.R              = 
EOF

# Iniciar o Wiimote com o Mouse sendo controlado pela WiiCam.
wminput -c ir_ptr $MAC_Wiimote

# Iniciar o Wiimote com o Mouse sendo controlado pelos Acelerometros.
wminput -d $MAC_Wiimote' > "$diretorio_Padrao/Wiimote/Wiimote.sh"

chmod +x "$diretorio_Padrao/Wiimote/Wiimote.sh"

sh "$diretorio_Padrao/Wiimote/Wiimote.sh"

###########################################################################################################################################################

mkdir "$diretorio_Padrao/ZeroFill"

rm "$diretorio_Padrao/ZeroFill/ZeroFill.sh" -f

echo '#!/bin/sh

sudo gparted

echo "Informe a unidade."

read unidade

if [ -e "/dev/$unidade" ]; then
	echo "Informe o numero de iteracoes a serem realizadas para formatar com dados uns."

	read iteracoes1
	
	echo "Informe o numero de iteracoes a serem realizadas para formatar com dados randomicos."

	read iteracoes2

	echo "Informe o numero de iteracoes a serem realizadas para formatar com dados zero."

	read iteracoes3

	echo "Informe o numero de iteracoes a serem realizadas para formatar pelo shred."

	read iteracoes4

	if [ $iteracoes1 -gt 0 ]
	then
		i=0
		while [ $i -lt $iteracoes1 ]
		do
			echo "O processo que formata com dados uns foi iniciado... Iteracao n. `expr $i '+' 1`."
			sudo mkfs.vfat /dev/$unidade -I
			sudo dcfldd if=/dev/full of=/dev/$unidade bs=1M
		   	let i++
			echo "A unidade foi formatada com uns."
		done
	fi
	
	if [ $iteracoes2 -gt 0 ]
	then
		i=0
		while [ $i -lt $iteracoes2 ]
		do
			echo "O processo que formata com dados randomicos foi iniciado... Iteracao n. `expr $i '+' 1`."
			sudo mkfs.vfat /dev/$unidade -I
			sudo dcfldd if=/dev/urandom of=/dev/$unidade bs=1M
		   	let i++
			echo "A unidade foi randomizada."
		done
	fi
	
	if [ $iteracoes3 -gt 0 ]
	then
		i=0
		while [ $i -lt $iteracoes3 ]
		do
			echo "O processo que formata com dados zero foi iniciado... Iteracao n. `expr $i '+' 1`."
			sudo mkfs.vfat /dev/$unidade -I
			sudo dcfldd if=/dev/zero of=/dev/$unidade bs=1M
		   	let i++
			echo "A unidade foi zerada."
		done
	fi

	if [ $iteracoes4 -gt 0 ]
	then
		echo "O processo que formata pelo shred foi iniciado..."
		iteracoes4=`expr $iteracoes4 '-' 1`
		sudo mkfs.vfat /dev/$unidade -I
		sudo shred -n $iteracoes4 -vz /dev/$unidade
		echo "A unidade foi formatada pelo shred."
	fi
else
	echo "Verifique se a unidade informada esta correta."
fi 

echo "Pressione qualquer tecla para sair."
read sair' > "$diretorio_Padrao/ZeroFill/ZeroFill.sh"

chmod +x "$diretorio_Padrao/ZeroFill/ZeroFill.sh"

# sh "$diretorio_Padrao/ZeroFill/ZeroFill.sh"

###########################################################################################################################################################

sudo mkdir "/usr/share/gnome/autostart"

sudo rm "/usr/share/gnome/autostart/CairoDock.desktop" -f

# Cria o arquivo de inicializacao do CairoDock no Gnome
echo "# Local que o arquivo CairoDock.desktop deverá ser salvo: /usr/share/gnome/autostart/CairoDock.desktop
[Desktop Entry]
Encoding=UTF-8
Name=Cairo Dock
Comment[br]=Iniciar o Cairo Dock ao entrar no Gnome
# Exemplo: Exec=<COLOQUE AQUI O PROGRAMA QUE VOCÊ DESEJA EXECUTAR>
Exec=cairo-dock
Terminal=false
Type=Application
Categories=
Name[en_US]=Cairo Dock" > "$diretorio_Padrao/CairoDock/CairoDock.desktop"

sudo cp "$diretorio_Padrao/CairoDock/CairoDock.desktop" "/usr/share/gnome/autostart/CairoDock.desktop" 

chmod +x "$diretorio_Padrao/CairoDock/CairoDock.desktop"

sudo chmod +x "/usr/share/gnome/autostart/CairoDock.desktop"

###########################################################################################################################################################

sudo mkdir "/usr/share/mate/autostart"

sudo rm "/usr/share/mate/autostart/CairoDock.desktop" -f

# Cria o arquivo de inicializacao do CairoDock no Mate
echo "# Local que o arquivo CairoDock.desktop deverá ser salvo: /usr/share/mate/autostart/CairoDock.desktop
[Desktop Entry]
Encoding=UTF-8
Name=Cairo Dock
Comment[br]=Iniciar o Cairo Dock ao entrar no Mate
# Exemplo: Exec=<COLOQUE AQUI O PROGRAMA QUE VOCÊ DESEJA EXECUTAR>
Exec=cairo-dock
Terminal=false
Type=Application
Categories=
Name[en_US]=Cairo Dock" > "$diretorio_Padrao/CairoDock/CairoDock.desktop"

sudo cp "$diretorio_Padrao/CairoDock/CairoDock.desktop" "/usr/share/mate/autostart/CairoDock.desktop" 

chmod +x "$diretorio_Padrao/CairoDock/CairoDock.desktop"

sudo chmod +x "/usr/share/mate/autostart/CairoDock.desktop"

###########################################################################################################################################################

sudo mkdir "/usr/share/gnome/autostart"

sudo rm "/usr/share/gnome/autostart/Conky.desktop" -f

# Cria o arquivo de inicializacao do Conky no Gnome
echo "# Local que o arquivo Conky.desktop deverá ser salvo: /usr/share/gnome/autostart/Conky.desktop
[Desktop Entry]
Encoding=UTF-8
Name=Conky
Comment[br]=Iniciar o Conky ao entrar no Gnome
# Exemplo: Exec=<COLOQUE AQUI O PROGRAMA QUE VOCÊ DESEJA EXECUTAR>
Exec=$diretorio_Padrao/Conky/Conky.sh
Terminal=false
Type=Application
Categories=
Name[en_US]=Conky" > "$diretorio_Padrao/Conky/Conky.desktop"

sudo cp "$diretorio_Padrao/Conky/Conky.desktop" "/usr/share/gnome/autostart/Conky.desktop"

chmod +x "$diretorio_Padrao/Conky/Conky.desktop"

sudo chmod +x "/usr/share/gnome/autostart/Conky.desktop"

###########################################################################################################################################################

sudo mkdir "/usr/share/mate/autostart"

sudo rm "/usr/share/mate/autostart/Conky.desktop" -f

# Cria o arquivo de inicializacao do Conky no Mate
echo "# Local que o arquivo Conky.desktop deverá ser salvo: /usr/share/mate/autostart/Conky.desktop
[Desktop Entry]
Encoding=UTF-8
Name=Conky
Comment[br]=Iniciar o Conky ao entrar no Mate
# Exemplo: Exec=<COLOQUE AQUI O PROGRAMA QUE VOCÊ DESEJA EXECUTAR>
Exec=$diretorio_Padrao/Conky/Conky.sh
Terminal=false
Type=Application
Categories=
Name[en_US]=Conky" > "$diretorio_Padrao/Conky/Conky.desktop"

sudo cp "$diretorio_Padrao/Conky/Conky.desktop" "/usr/share/mate/autostart/Conky.desktop"

chmod +x "$diretorio_Padrao/Conky/Conky.desktop"

sudo chmod +x "/usr/share/mate/autostart/Conky.desktop"

###########################################################################################################################################################

sudo mkdir "/usr/share/gnome/autostart"

sudo rm "/usr/share/gnome/autostart/Montador.desktop" -f

# Cria o arquivo de inicializacao do Montador no Gnome
echo "# Local que o arquivo Montador.desktop deverá ser salvo: /usr/share/gnome/autostart/Montador.desktop
[Desktop Entry]
Encoding=UTF-8
Name=Montador
Comment[br]=Montar dispositivos de armazenamento ao entrar no Gnome
# Exemplo: Exec=<COLOQUE AQUI O PROGRAMA QUE VOCÊ DESEJA EXECUTAR>
Exec='/etc/init.d/Servico_Montador' start
Terminal=false
Type=Application
Categories=
Name[en_US]=Montador" > "$diretorio_Padrao/Montador/Montador.desktop"

sudo cp "$diretorio_Padrao/Montador/Montador.desktop" "/usr/share/gnome/autostart/Montador.desktop"

chmod +x "$diretorio_Padrao/Montador/Montador.desktop"

sudo chmod +x "/usr/share/gnome/autostart/Montador.desktop"

###########################################################################################################################################################

sudo mkdir "/usr/share/mate/autostart"

sudo rm "/usr/share/mate/autostart/Montador.desktop" -f

# Cria o arquivo de inicializacao do Montador no Mate
echo "# Local que o arquivo Montador.desktop deverá ser salvo: /usr/share/mate/autostart/Montador.desktop
[Desktop Entry]
Encoding=UTF-8
Name=Montador
Comment[br]=Montar dispositivos de armazenamento ao entrar no Mate
# Exemplo: Exec=<COLOQUE AQUI O PROGRAMA QUE VOCÊ DESEJA EXECUTAR>
Exec='/etc/init.d/Servico_Montador' start
Terminal=false
Type=Application
Categories=
Name[en_US]=Montador" > "$diretorio_Padrao/Montador/Montador.desktop"

sudo cp "$diretorio_Padrao/Montador/Montador.desktop" "/usr/share/mate/autostart/Montador.desktop"

chmod +x "$diretorio_Padrao/Montador/Montador.desktop"

sudo chmod +x "/usr/share/mate/autostart/Montador.desktop"

###########################################################################################################################################################

sudo mkdir "/usr/share/gnome/autostart"

sudo rm "/usr/share/gnome/autostart/Wiimote.desktop" -f

# Cria o arquivo de inicializacao do Wiimote no Gnome
echo "# Local que o arquivo Wiimote.desktop deverá ser salvo: /usr/share/gnome/autostart/Wiimote.desktop
[Desktop Entry]
Encoding=UTF-8
Name=Wiimote
Comment[br]=Iniciar o Wiimote ao entrar no Gnome
# Exemplo: Exec=<COLOQUE AQUI O PROGRAMA QUE VOCÊ DESEJA EXECUTAR>
Exec=$diretorio_Padrao/Wiimote/Wiimote.sh
Terminal=false
Type=Application
Categories=
Name[en_US]=Wiimote" > "$diretorio_Padrao/Wiimote/Wiimote.desktop"

sudo cp "$diretorio_Padrao/Wiimote/Wiimote.desktop" "/usr/share/gnome/autostart/Wiimote.desktop"

chmod +x "$diretorio_Padrao/Wiimote/Wiimote.desktop"

sudo chmod +x "/usr/share/gnome/autostart/Wiimote.desktop"

###########################################################################################################################################################

sudo mkdir "/usr/share/mate/autostart"

sudo rm "/usr/share/mate/autostart/Wiimote.desktop" -f

# Cria o arquivo de inicializacao do Wiimote no Mate
echo "# Local que o arquivo Wiimote.desktop deverá ser salvo: /usr/share/mate/autostart/Wiimote.desktop
[Desktop Entry]
Encoding=UTF-8
Name=Wiimote
Comment[br]=Iniciar o Wiimote ao entrar no Mate
# Exemplo: Exec=<COLOQUE AQUI O PROGRAMA QUE VOCÊ DESEJA EXECUTAR>
Exec=$diretorio_Padrao/Wiimote/Wiimote.sh
Terminal=false
Type=Application
Categories=
Name[en_US]=Wiimote" > "$diretorio_Padrao/Wiimote/Wiimote.desktop"

sudo cp "$diretorio_Padrao/Wiimote/Wiimote.desktop" "/usr/share/mate/autostart/Wiimote.desktop"

chmod +x "$diretorio_Padrao/Wiimote/Wiimote.desktop"

sudo chmod +x "/usr/share/mate/autostart/Wiimote.desktop"

###########################################################################################################################################################
