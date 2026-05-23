#!/usr/bin/python
# -*- coding: utf-8 -*-
# Nome do arquivo: Notificacao_Montador.py

import dbus
icon = "/home/mint/Personalizacao/Wiimote/Wiimote.sh"
title = "Wiimote"
text = "Favor pressionar os botoes 1 + 2 para utilizar o Wiimote."
 
bus = dbus.SessionBus()
obj = bus.get_object("org.freedesktop.Notifications", 
                    "/org/freedesktop/Notifications")
dbus_notify = dbus.Interface(obj, "org.freedesktop.Notifications")
dbus_notify.Notify("notify", 0, icon, title, text, "", {}, 4000)
