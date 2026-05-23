#!/bin/bash

mount -o remount,rw /
unlink /etc/localtime
ln -s /usr/share/zoneinfo/America/Sao_Paulo localtime