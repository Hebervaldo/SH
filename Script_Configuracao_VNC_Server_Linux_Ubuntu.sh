#!/bin/bash

sudo apt-get update && sudo apt-get -y dist-upgrade
sudo apt-get install tightvncserver -y
sudo apt-get install ubuntu-desktop gnome-panel gnome-settings-daemon metacity nautilus gnome-terminal -y
sudo apt-get install --no-install-recommends ubuntu-desktop gnome-panel gnome-settings-daemon metacity nautilus gnome-terminal -y
sudo apt install xfce4 xfce4-goodies -y

mkdir -p /etc/vncserver
touch /etc/vncserver/vncservers.conf

'VNCSERVERS="1:root 2:usuario"
VNCSERVERARGS[1]="-geometry 1280x720 -depth 24"
VNCSERVERARGS[2]="-geometry 800x600 -depth 8"' > "/etc/vncserver/vncservers.conf"

touch /etc/init.d/vncserver
chmod +x /etc/init.d/vncserver

'#!/bin/bash

unset VNCSERVERARGS
VNCSERVERS=""
[ -f /etc/vncserver/vncservers.conf ] && . /etc/vncserver/vncservers.conf
prog=$"VNC server"

start() {
        . /lib/lsb/init-functions
        REQ_USER=$2
        echo -n $"Starting $prog: "
        ulimit -S -c 0 >/dev/null 2>&1
        RETVAL=0
        for display in ${VNCSERVERS}
        do
                export USER="${display##*:}"
                if test -z "${REQ_USER}" -o "${REQ_USER}" == ${USER} ; then
                        echo -n "${display} "
                        unset BASH_ENV ENV
                        DISP="${display%%:*}"
                        export VNCUSERARGS="${VNCSERVERARGS[${DISP}]}"
                        su ${USER} -c "cd ~${USER} && [ -f .vnc/passwd ] && vncserver :${DISP} ${VNCUSERARGS}"
                fi
        done
}

stop() {
        . /lib/lsb/init-functions
        REQ_USER=$2
        echo -n $"Shutting down VNCServer: "
        for display in ${VNCSERVERS}
        do
                export USER="${display##*:}"
                if test -z "${REQ_USER}" -o "${REQ_USER}" == ${USER} ; then
                        echo -n "${display} "
                        unset BASH_ENV ENV
                        export USER="${display##*:}"
                        su ${USER} -c "vncserver -kill :${display%%:*}" >/dev/null 2>&1
                fi
        done
        echo -e "\n"
        echo "VNCServer Stopped"
}

case "$1" in
start)
start $@
;;
stop)
stop $@
;;
restart|reload)
stop $@
sleep 3
start $@
;;
condrestart)
if [ -f /var/lock/subsys/vncserver ]; then
stop $@
sleep 3
start $@
fi
;;
status)
status Xvnc
;;
*)
echo $"Usage: $0 {start|stop|restart|condrestart|status}"
exit 1
esac' > "/etc/init.d/vncserver"

su root -c vncserver
su usuario -c vncserver

cp /root/.vnc/xstartup /root/.vnc/xstartup.original
cp /home/usuario/.vnc/xstartup /home/usuario/.vnc/xstartup.original

'#!/bin/sh
[ -x /etc/vnc/xstartup ] && exec /etc/vnc/xstartup
[ -r $HOME/.Xresources ] && xrdb $HOME/.Xresources
xsetroot -solid grey
x-window-manager &
gnome-session &
gnome-panel &
gnome-settings-daemon &
metacity &
nautilus &' > "/root/.vnc/xstartup.gnome"
cp /root/.vnc/xstartup.gnome /home/usuario/.vnc/xstartup.gnome

'#!/bin/bash
xrdb $HOME/.Xresources
startxfce4 &' > "/root/.vnc/xstartup.xfce4"
cp /root/.vnc/xstartup.xfce4 /home/usuario/.vnc/xstartup.xfce4

cp /root/.vnc/xstartup.gnome /root/.vnc/xstartup
cp /home/usuario/.vnc/xstartup.gnome /home/usuario/.vnc/xstartup

update-rc.d vncserver defaults 99

service vncserver start