#!/usr/bin/python
# -*- coding: utf-8 -*-
# Nome do arquivo: Notificacao_Aplicativos.py

import dbus
icon = "/home/mint/Personalizacao/Aplicativos/Aplicativos.sh"
title = "Aplicativos"
text = "Instalando os arquivos que estao contidos no diretorio Dkpg."
 
bus = dbus.SessionBus()
obj = bus.get_object("org.freedesktop.Notifications", 
                    "/org/freedesktop/Notifications")
dbus_notify = dbus.Interface(obj, "org.freedesktop.Notifications")
dbus_notify.Notify("notify", 0, icon, title, text, "", {}, 4000) 
