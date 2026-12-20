#!/bin/bash

clear

cat << 'EOF'
Enter The Void
*voidlinux xorg setup script*

- Graphics Driver
0: Intel
1: AMD

EOF

read -p "Enter: " driver

if [ $driver -ne "0" -a $driver -ne "1" ]; then
  echo "Invalid: $driver"
  exit
fi

sudo xbps-install -Sy
sudo xbps-install -y linux-firmware-$([[ $driver =  "0" ]] && echo "intel" || echo "amd") mesa-dri

sudo xbps-install -y dbus\
                     elogind\
                     polkit\
                     pipewire\
                     wireplumber

sudo xbps-install -y xorg-minimal\
                     xclip\
                     xwallpaper\
                     xsetroot\
                     setxkbmap\
                     libX11\
                     libXft\
                     libXinerama\
                     freetype\
                     fontconfig\
                     base-devel\
                     libX11-devel\
                     libXft-devel\
                     libXinerama-devel\
                     freetype-devel\
                     fontconfig-devel\
                     xdg-user-dirs\

xdg-user-dirs-update
sudo make -C ./suckless/dwm-6.8 clean install
sudo make -C ./suckless/st-0.9.3 clean install
sudo make -C ./suckless/dmenu-5.4 clean install

sudo xbps-remove -Ry base-devel\
                     libX11-devel\
                     libXft-devel\
                     libXinerama-devel\
                     freetype-devel\
                     fontconfig-devel\
                     xdg-user-dirs\
                     curl
sudo xbps-remove -Oyo

sudo ln -s /etc/sv/dbus /var/service
mkdir -p ~/.cache
mkdir -p ~/.local/share/fonts
cp -fv ./resources/.xinitrc ~/.xinitrc
cp -fv ./resources/statusbar.sh ~/statusbar.sh
cp -fv ./resources/wallpaper.png ~/wallpaper.png
cp -fv ./resources/JetBrainsMonoNerdFont-Regular.ttf ~/.local/share/fonts/JetBrainsMonoNerdFont-Regular.ttf
sudo cp -fv ./resources/dmenu_drun /usr/local/bin
sudo chmod -R 755 ~/.cache
sudo chmod +x ~/statusbar.sh
sudo chmod +x /usr/local/bin/dmenu_drun
sudo mkdir -p /etc/pipewire/pipewire.conf.d
sudo ln -s /usr/share/examples/wireplumber/10-wireplumber.conf /etc/pipewire/pipewire.conf.d/
sudo ln -s /usr/share/examples/pipewire/20-pipewire-pulse.conf /etc/pipewire/pipewire.conf.d/
