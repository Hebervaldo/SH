#!/bin/bash

diretorio_Padrao="/home/mint/Personalizacao"
usuario="mint"

diretorio_Ponto_Montagem="/media/$usuario"

if [ ! -d "/media" ]
then
	mkdir "/media"
fi

valorInferior="1"
valorSuperior="10"

unidadenumero=`ls /dev | grep 'sd' | sed 's/\"//g' | cut -c 3-4`

for unidade in $unidadenumero
do
	numero=`echo $unidade sed 's/\"//g' | cut -c 2-2`

	if [ ! -f $numero ]
	then
		diretorioMontado=`cat "/etc/mtab" | /bin/grep "/dev/sd$unidade" | /usr/bin/awk '{print $2}' | /bin/sed 's/\"//g'`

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
						expressao=`/sbin/blkid | /bin/grep "/dev/sd$unidade" | /usr/bin/awk '{print $'"$count"'}' | /bin/sed 's/\"//g' | egrep 'UUID' -o`
						if [ "$expressao" = 'UUID' ]
						then
							posicao="$count"
						fi
					done

					UUID=`/sbin/blkid | /bin/grep "/dev/sd$unidade" | /usr/bin/awk '{print $'"$posicao"'}' | /bin/sed 's/\"//g' | cut -c 6-42`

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

for unidade in $(ls $diretorio_Ponto_Montagem | grep 'sd' | sed 's/\"//g')
do
	if [ -f $(ls /dev | grep 'sd' | sed 's/\"//g' | grep $unidade) ]
	then
		umount -f "/dev/$unidade"
		unidadeUuid=`echo $unidade | sed 's/\"//g' | cut -c 2-4`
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

for unidade in $(ls $diretorio_Ponto_Montagem | grep 'Sd' | sed 's/\"//g')
do
	unidadeAux=`echo $unidade | sed 's/\"//g' | cut -c 2-4`
	unidadeAux="s$unidadeAux"
	if [ -f $(ls /dev | grep 'sd' | sed 's/\"//g' | grep "$unidadeAux") ]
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
done
