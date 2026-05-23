#!/bin/bash

export DISPLAY=:0

LOCK="/tmp/Servico_Montador.lock"
LOG="/tmp/Servico_Montador.log"

diretorio_Padrao="/home/mint/Personalizacao"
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
Processo=`ps -e | grep "$nomeProcesso" | grep -v grep | /usr/bin/awk '{print $4}' | cut -b 1-"${#nomeProcesso}"`
if [ "$Processo" != "" ]
then
	killall -e "$Processo"
fi
exit 0
