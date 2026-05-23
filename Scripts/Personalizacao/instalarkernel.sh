#!/bin/bash

rm -r ArquivoCompleto
echo $1 >> ArquivoCompleto
nomeArquivo=`cut -c-12 ArquivoCompleto`
rm -r ArquivoCompleto
rm -r /usr/src$nomeArquivo
tar -xvJf $1
cd /usr/src/$nomeArquivo
make menuconfig
make
make modules
make modules_install
make install
