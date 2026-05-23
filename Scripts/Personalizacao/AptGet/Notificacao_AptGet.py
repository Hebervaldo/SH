#!/usr/bin/python
# -*- coding: utf-8 -*-
# Nome do arquivo: Notificacao_AptGet.py

import dbus
icon = "/home/mint/Personalizacao/AptGet/AptGet.sh"
title = "Aplicativos"
text = "Baixando os arquvivos via apt-get e copiando-os para o diretorio Dkpg."
 
bus = dbus.SessionBus()
obj = bus.get_object("org.freedesktop.Notifications", 
                    "/org/freedesktop/Notifications")
dbus_notify = dbus.Interface(obj, "org.freedesktop.Notifications")
dbus_notify.Notify("notify", 0, icon, title, text, "", {}, 4000) 
