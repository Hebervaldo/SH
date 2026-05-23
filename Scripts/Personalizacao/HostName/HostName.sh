#!/bin/bash

echo "Especifique, logo abaixo, o novo hostname da maquina:"
read novohostname
velhohostname=`cat "/etc/hostname"` 
sed -i "s/$velhohostname/$novohostname/g" "/etc/hostname"
sed -i "s/$velhohostname/$novohostname/g" "/etc/hosts"
