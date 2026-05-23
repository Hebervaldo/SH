#!/usr/bin/python
# -*- coding: utf-8 -*-
# Nome do arquivo: Notificacao_Conky.py

import dbus
icon = "/home/mint/Personalizacao/Conky/Conky.sh"
title = "Conky"
text = "Executando o Monitor de Desempenho e Processos."
 
bus = dbus.SessionBus()
obj = bus.get_object("org.freedesktop.Notifications", 
                    "/org/freedesktop/Notifications")
dbus_notify = dbus.Interface(obj, "org.freedesktop.Notifications")
dbus_notify.Notify("notify", 0, icon, title, text, "", {}, 4000) 
