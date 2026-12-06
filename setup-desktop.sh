#!/bin/bash
set -e
cd "$(dirname "$0")"
sudo apt-get update
sudo apt-get install -y xfce4 xfce4-terminal tigervnc-standalone-server novnc websockify dbus-x11
if [ -f assets/piriquito-records.deb ]; then sudo apt-get install -y "$PWD/assets/piriquito-records.deb"; fi
mkdir -p ~/.vnc ~/Desktop
if [ -f /usr/share/applications/piriquito-records.desktop ]; then cp /usr/share/applications/piriquito-records.desktop ~/Desktop/; chmod +x ~/Desktop/piriquito-records.desktop; fi
cat > ~/.vnc/xstartup <<'EOF'
#!/bin/sh
unset SESSION_MANAGER
unset DBUS_SESSION_BUS_ADDRESS
exec dbus-run-session startxfce4
EOF
chmod +x ~/.vnc/xstartup
echo 'Run bash start-desktop.sh to open the desktop.'
