#!/bin/sh

diretorio_Padrao="/home/mint/Personalizacao"

chmod +x "$diretorio_Padrao/Wiimote/Notificacao_Wiimote.py"
"$diretorio_Padrao/Wiimote/Notificacao_Wiimote.py"

echo "Voce deverá carregar este script no modo Administrador."

# Carregar o modulo do kernel uinput ao tempo que o boot esta sendo executado.
echo "uinput" >> /etc/modules
# Carregar manualmente o modulo uinput.
modprobe uinput
# Criar um servico (daemon).
cat >/usr/sbin/wminputd <<"EOF"
#!/bin/bash
#read the config file
./etc/wminputd.conf
export DISPLAY=:0

while true
do
        #check if the Orbiter/OrbiterGL is already running!
        if [ "$(pidof OrbiterGL)$(pidof Orbiter)" ]
        then

                #check if the wiimote is already connected
                if [ -z "$(hcitool con|grep $WIIMOTE_BDADDR)" ]
                then
                        PID=$(pidof wminput)
                        if [ "$PID" ]
                        then
                                kill -9 $PID
                        fi
                        #check if WiiMote is in range (prevents spawning devices every 10 secs)
                        if [ "$(hcitool scan|grep $WIIMOTE_BDADDR)" ]
                        then
                                #mouse acceleration, adjust to your liking
                                #see also: "man xset" and/or "xset -h"
#                               xset m 1/2 3
                                wminput -c ir_ptr $WIIMOTE_BDADDR &
                        fi
                fi

       fi

       sleep 5

done

EOF

# Fornecer permissao de execucao ao servico wminputd.
chmod 755 /usr/sbin/wminputd

echo 'Caso veja este aviso, nao se esqueca de pressionar os botoes 1+2 do wiimote para permitir que o hcitool scan o localize.'

# Permitir que o sistema durma por dez segundos para que voce veja o aviso.
sleep 10

# Encontra o MAC do Wiimote.
MAC_Wiimote=`hcitool scan | grep "Nintendo" | grep -v grep | sed -e '/^$/D' | cut -c 2-18`

# Cria o arquivo de configuracao do wminputd
touch /etc/wminputd.conf
echo "#this is the config file for the wminputd
#enter the wiimote mac address, you can find it with
#hcitool scan  and then press the red button
#besides the battery's off the wiimote
#Then place the show'n mac address as follows
WIIMOTE_BDADDR='$MAC_Wiimote'" > /etc/wminputd.conf

# Cria o arquivo wminputd no diretorio init.d para que inicie junto ao sistema.
cat >/etc/init.d/wminputd <<"EOF"
#!/bin/sh
# Start/stop the wminputd daemon.
#
### BEGIN INIT INFO
# Provides:          wminputd
# Required-Start:    $syslog $time
# Required-Stop:     $syslog $time
# Default-Start:     2 3 4 5
# Default-Stop:      0 1 6
# Short-Description: mousemodule
# Description:       wminputd
#
#
#
### END INIT INFO


test -f /usr/sbin/wminputd || exit 0
. /lib/lsb/init-functions

case "$1" in
start)  log_daemon_msg "Starting wii-remote mousemodule" "wminputd"
        start-stop-daemon -b --start --quiet --pidfile /var/run/wminputd.pid --name wminputd --startas /usr/sbin/wminputd -- $LSBNAMES
        log_end_msg $?
        ;;
stop)   log_daemon_msg "Stopping wii-mote mousemodule" "wminputd"
        start-stop-daemon --stop --quiet --pidfile /var/run/wminputd.pid --name wminputd
        log_end_msg $?
        ;;
restart) log_daemon_msg "Restarting wii-mote mousemdule" "wminputd"
        start-stop-daemon --stop --retry 5 --quiet --pidfile /var/run/wminputd.pid --name wminputd
        start-stop-daemon -b --start --quiet --pidfile /var/run/wminputd.pid --name wminputd --startas /usr/sbin/wminputd -- $LSBNAMES
        log_end_msg $?
        ;;
*)      log_action_msg "Usage: /etc/init.d/wminputd {start|stop|restart}"
        exit 2
        ;;
esac
exit 0
EOF

# Fornecer permissao de execucao ao servico wminputd na pasta init.d.
chmod 755 /etc/init.d/wminputd

# Atualizar wminputd para os valores padroes.
update-rc.d wminputd defaults

# Iniciar o servico wminputd.
/etc/init.d/wminputd stop

# Alterar o arquivo ir_ptr, para permitir o controle do Wiimote como se fosse um mouse.
cat >/etc/cwiid/wminput/ir_ptr <<"EOF"
#ir_ptr

include buttons
 
#IR pointer 

Plugin.ir_ptr.X = ~ABS_X
Plugin.ir_ptr.Y = ~ABS_Y

#buttons

Wiimote.A               = BTN_LEFT
Wiimote.B               = BTN_RIGHT
Wiimote.Up              = KEY_KATAKANA
Wiimote.Down    = KEY_KPENTER
Wiimote.Left    = KEY_HENKAN
Wiimote.Right   = KEY_MUHENKAN
Wiimote.Minus   = KEY_BACK
Wiimote.Plus    = KEY_FORWARD
Wiimote.Home    = KEY_HOME
Wiimote.1               = KEY_SLASH
Wiimote.2               = KEY_SPACE

#Nunchuk.C              = BTN_LEFT
#Nunchuk.Z              = BTN_RIGHT
#
#Classic.Up             = KEY_UP
#Classic.Down   = KEY_DOWN
#Classic.Left   = KEY_LEFT
#Classic.Right  = KEY_RIGHT
#Classic.Minus  = KEY_BACK
#Classic.Plus   = KEY_FORWARD
#Classic.Home   = KEY_HOME
#Classic.A              = BTN_LEFT
#Classic.B              = BTN_RIGHT
#Classic.X              = 
#Classic.Y              = 
#Classic.ZL             = 
#Classic.ZR             = 
#Classic.L              = 
#Classic.R              = 
EOF

# Iniciar o Wiimote com o Mouse sendo controlado pela WiiCam.
wminput -c ir_ptr $MAC_Wiimote

# Iniciar o Wiimote com o Mouse sendo controlado pelos Acelerometros.
wminput -d $MAC_Wiimote
