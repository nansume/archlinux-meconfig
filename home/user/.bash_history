Telegram
gparted
android

sudo su
sudo su root
su root
su -l root

cp /etc/X11/xinit/xinitrc ~/.xinitrc
nano ~/.xinitrc
startx
xrdb -merge /home/penguin/.Xresources

wget https://aur.archlinux.org/packages/lo/local-repo/local-repo.tar.gz
mkdir ~/local-aur/
cd ~/local-aur/
git clone https://aur.archlinux.org/yay.git
cd yay/
makepkg -si
yay -S aurutils vifm
aur sync yay aurutils vifm otter-browser

sudo nano /etc/makepkg.conf
sudo mkdir -m 0755 /srv/sources/
sudo chown penguin:penguin /srv/sources/

sudo nano /etc/pacman.conf

sudo pacman -Syu mingetty
command -v mingetty
mingetty --autologin penguin --noclear --nohostname

sudo mkdir -m 0755 /etc/systemd/system/getty@tty1.service.d/
sudo sh -c "> /etc/systemd/system/getty@tty2.service.d/autologin.conf"
sudo nano /etc/systemd/system/getty@tty2.service.d/autologin.conf
sudo systemctl restart getty@tty2

nano /etc/fstab

sudo systemctl status

swapon --help
swapoff /dev/zram1
sudo swapoff /dev/zram1
swapon -s

sudo mkdir -m 0755 /etc/systemd/zram-generator.conf.d/
sudo sh -c "> /etc/systemd/zram-generator.conf.d/zram0-swap.conf"

journalctl -xeu systemd-zram-setup@zram1

zramctl --help
sudo zramctl -r /dev/zram1
cat /proc/partitions

sudo pacman -Syu zram-generator

sudo systemctl stop systemd-zram-setup@zram1
sudo zramctl -r /dev/zram1
sudo systemctl daemon-reload

sudo systemctl start systemd-zram-setup@zram1
sudo systemctl restart systemd-zram-setup@zram1
sudo systemctl restart dev-zram1.swap
systemctl status systemd-zram-setup@zram1

df -m
mount

sudo grub-mkconfig -o /boot/grub/grub.cfg
sudo mkdir -m 0755 /etc/systemd/network/99-default.link.d/
sudo ln -s /dev/null /etc/udev/rules.d/80-net-setup-link.rules
sudo nano /etc/systemd/network/99-default.link.d/traditional-naming.conf
sudo nano /etc/fstab

sudo systemctl reboot

man aur

aur sync android-studio dunelegacy android-ndk ncurses5-compat-libs fdroidserver android-sdk android-sdk-build-tools android-sdk-platform-tools
aur sync -c fdroid-cli fdroid android-support-repository android-emulator 6relayd-git
aur-remove aurutils yay
aur sync --clean aurutils yay blink android-apktool-bin android-backup-extractor universal-android-debloater python-android-backup-tools
aur sync --clean 6relayd-git freelan hitch flexget consolekit polkit-consolekit polkit-qt4 aria2d daemonize pcsclite-git odhcpd-git
aur build --clean daemonize
aur repo

gpg --recv-keys CC2AF4472167BE03
sha256sum ~/.cache/aurutils/sync/fdroid/fdroid-linux-0.2.0.tar.gz

rm -v -rf -- /home/penguin/.cache/aurutils/sync/*/.git/
rm -v -- /home/penguin/.cache/aurutils/sync/*/.gitignore

sudo pacman -Syu openssl-3 cpython smartdns xsel xorg-mkfontscale xorg-setxkbmap xedit xorg-xedit xorg-xev xorg-xhost xorg-xinput xorg-xkbevd xorg-xkbutils
sudo pacman -Syu xorg-xvinfo xorg-xwd xorg-xwininfo xorg-xwud xorg-xbacklight xorg-xdpyinfo xorg-xdriinfo xorg-xcursorgen xorg-bdftopcf freeciv-gtk3
sudo pacman -Syu xorg-xkill xorg-xrefresh xorg-xset xlinks inotify-tools memtest86+ fbset usb_modeswitch vbetool gnome-calls
sudo pacman -R -c yay

ip link show
ifconfig

nano /etc/dillo/dillorc

sudo nano /etc/systemd/resolved.conf
sudo systemctl stop systemd-resolved
sudo systemctl status systemd-resolved
sudo systemctl disable systemd-resolved

sudo systemctl stop systemd-resolved-varlink.socket
sudo systemctl disable systemd-resolved-varlink.socket
sudo systemctl disable systemd-resolved-monitor.socket
sudo systemctl stop systemd-resolved-monitor.socket

tmux
sudo EDITOR=nano mc --nomouse
