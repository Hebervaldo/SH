#!/bin/bash

diretorio_Padrao="/home/mint/Personalizacao"

chmod +x "$diretorio_Padrao/Conky/Notificacao_Conky.py"
"$diretorio_Padrao/Conky/Notificacao_Conky.py"

mkdir "$diretorio_Padrao/Conky/Scripts"

for diretorio in  "$diretorio_Padrao/Conky/Scripts/Conky Debian-lua" "$diretorio_Padrao/Conky/Scripts/Conky Fedora-lua" "$diretorio_Padrao/Conky/Scripts/Conky Mint-lua" "$diretorio_Padrao/Conky/Scripts/Conky Mint-lua v2" "$diretorio_Padrao/Conky/Scripts/Conky OpenSUSE-lua" "$diretorio_Padrao/Conky/Scripts/Conky Ubuntu-lua"
do
	rm "$diretorio/conkyrc.sh" -f

	echo '#!/bin/bash

diretorio_Padrao="/home/mint/Personalizacao"

Diretorio_Executar=`cat "$diretorio_Padrao/Conky/Executar_Diretorio"`

if [ `whoami` = "root" ] 
then
	padrao_Diretorio="/`whoami`"
else
	padrao_Diretorio="/home/`whoami`"
fi

nomeProcesso="conky.sh"
Processo=`ps -e | grep "$nomeProcesso" | grep -v grep | /usr/bin/awk '{print $4}' | cut -b 1-"${#nomeProcesso}"`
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
conky -c "$padrao_Diretorio/.conky/conkyrc"' > "$diretorio/conkyrc.sh"

chmod +x "$diretorio/conkyrc.sh" 
done

for diretorio in "$diretorio_Padrao/Conky/Scripts/Conky Personalizado" 
do
	rm "$diretorio/conkyrc.sh" -f

	echo '#!/bin/sh

diretorio_Padrao="/home/mint/Personalizacao"

Diretorio_Executar=`cat "$diretorio_Padrao/Conky/Executar_Diretorio"`

if [ `whoami` = "root" ] 
then
	padrao_Diretorio="/`whoami`"
else
	padrao_Diretorio="/home/`whoami`"
fi

nomeProcesso="conky.sh"
Processo=`ps -e | grep "$nomeProcesso" | grep -v grep | /usr/bin/awk '{print $4}' | cut -b 1-"${#nomeProcesso}"`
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
conky -c "$padrao_Diretorio/.conky/conkyrc_Aux"' > "$diretorio/conkyrc.sh"

chmod +x "$diretorio/conkyrc.sh" 
done

for diretorio in "$diretorio_Padrao/Conky/Scripts/Conky Red"
do
	rm "$diretorio/conkyrc.sh" -f

	echo '#!/bin/bash

diretorio_Padrao="/home/mint/Personalizacao"

Diretorio_Executar=`cat "$diretorio_Padrao/Conky/Executar_Diretorio"`

if [ `whoami` = "root" ] 
then
	padrao_Diretorio="/`whoami`"
else
	padrao_Diretorio="/home/`whoami`"
fi

nomeProcesso="conky.sh"
Processo=`ps -e | grep "$nomeProcesso" | grep -v grep | /usr/bin/awk '{print $4}' | cut -b 1-"${#nomeProcesso}"`
if [ "$Processo" != "" ]
then
	killall -e "$Processo"
fi

rm -r "$padrao_Diretorio/.conky"
rm -r "$padrao_Diretorio/.lua"
mkdir "$padrao_Diretorio/.conky"
cp -a "$diretorio_Padrao/Conky/$Diretorio_Executar/.conky" "$padrao_Diretorio"
chmod +x "$padrao_Diretorio/.conky/conkyrc_red"
conky -c "$padrao_Diretorio/.conky/conkyrc_red"' > "$diretorio/conkyrc.sh"

chmod +x "$diretorio/conkyrc.sh" 
done

Diretorio_Executar="`cat $diretorio_Padrao/Conky/Executar_Diretorio`"

sh "$diretorio_Padrao/Conky/$Diretorio_Executar/conkyrc.sh"
