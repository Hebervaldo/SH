#!/usr/bin/python
# -*- coding: utf-8 -*-
# Nome do arquivo: Notificacao_Montador.py

import dbus
icon = "/home/mint/Personalizacao/Montador/Montador.sh"
title = "Montador"
text = "Montando dispositivos de armazenamento."
 
bus = dbus.SessionBus()
obj = bus.get_object("org.freedesktop.Notifications", 
                    "/org/freedesktop/Notifications")
dbus_notify = dbus.Interface(obj, "org.freedesktop.Notifications")
dbus_notify.Notify("notify", 0, icon, title, text, "", {}, 4000)
