#!/bin/sh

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
			echo "O processo que formata com dados uns foi iniciado... Iteracao n. `expr $i + 1`."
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
			echo "O processo que formata com dados randomicos foi iniciado... Iteracao n. `expr $i + 1`."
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
			echo "O processo que formata com dados zero foi iniciado... Iteracao n. `expr $i + 1`."
			sudo mkfs.vfat /dev/$unidade -I
			sudo dcfldd if=/dev/zero of=/dev/$unidade bs=1M
		   	let i++
			echo "A unidade foi zerada."
		done
	fi

	if [ $iteracoes4 -gt 0 ]
	then
		echo "O processo que formata pelo shred foi iniciado..."
		iteracoes4=`expr $iteracoes4 - 1`
		sudo mkfs.vfat /dev/$unidade -I
		sudo shred -n $iteracoes4 -vz /dev/$unidade
		echo "A unidade foi formatada pelo shred."
	fi
else
	echo "Verifique se a unidade informada esta correta."
fi 

echo "Pressione qualquer tecla para sair."
read sair
