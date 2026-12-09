man pacman

pacman -Syu libfaketime ecryptfs-utils fuseiso dosfstools memtester gparted lm_sensors f2fs-tools lcdtest lxterminal miredo i2pd
pacman -Syu rtmpdump aria2 radvd ndisc6 iperf dhcpcd dropbear mcabber sshfs curlftpfs dnsmasq dnscrypt-proxy tcpdump speedtest-cli
pacman -Syu fbgrab zenity warzone2100 freedroidrpg xonotic mednafen mtr nmap iftop mpv mplayer vorbis-tools alsa-utils shotwell fbida
pacman -Syu supertuxkart strace dialog cmake ccache android-tools git fossil ocrad cpulimit testdisk unzip iat loop-aes-losetup vim
pacman -Syu testdisk unzip vim abiword calligra fdupes bochs abiword calligra fbterm fdupes nnn atril evince html2text espeak-ng
pacman -Syu wine clamav upx rsnapshot tmux tmate pax-utils f3 binwalk antiword catdoc dictd djview docx2txt ghostscript sdcv tesseract
pacman -Syu muon scons bmake b2 build2 samurai duktape mujs php quickjs-ng tcl scons bmake samurai php quickjs-ng tcl pkgconf
pacman -Syu dgen-sdl simutrans mutt exim msmtp opensmtpd android-file-transfer android-udev waydroid openbsd-netcat libnotify timidity++ feh
pacman -Syu qmplay pipewire haruna netperf davfs2 lftp coturn telegram-desktop ngircd irssi dircproxy popa3d qmail autossh 6tunnel stunnel tigervnc
pacman -Syu n2n rtorrent dante microsocks privoxy tinyproxy baresip mumble umurmur badvpn fastd tinc wpa-supplicant calc fakechroot
pacman -Syu psi prosody gajim xfdesktop libreoffice scrcpy libx86 0ad mednafen cmake cmake3 ndisc6 freelan lm_sensors hdparm hwinfo
pacman -Syu fltk dbus-glib libgcrypt xautoclick fox php-cgi ciwiki htdig dillo elinks lagrange luakit netrider qtweb surf uzbl vimb
pacman -Syu ladybird-bin ladybird efivar libfaketime mtdev unscd usbutils parted ecryptfs-utils fuseiso
pacman -Syu cgit kcaldav luci nanoblogger privatebin seeks superscript-shttpd swiggle swish-e ttyd uwebsockets
pacman -Syu lzop musl kernel-headers-musl rust-musl aurutils vifm yay systemd-sysvcompat lib32-mesa wine-staging
pacman -Syu wine-staging lutris gamemode innoextract lib32-gamemode lib32-mesa-libgl xorg-xgamma less cmake3-bin
pacman -Syu android-studio ncurses5-compat-libs android-ndk fdroidserver testdisk cpulimit
pacman -Syu android-sdk android-sdk-build-tools android-sdk-platform-tools maven gradle android-support-repository virtualbox
pacman -Syu virtualbox-guest-iso virtualbox-ext-vnc android-emulator fdroid-cli fdroid
pacman -Syu proot fakeroot-tcp firejail kmscon lfsb memtester xinetd calc gnome-maps boost boost-libs 6tunnel
pacman -Syu boost-65-compat boost-65-compat-libs fcgi uriparser perl-syntax-keyword-try libsoup dillo lighttpd

ln -s libboost_system.so.1.65.1 /lib64/libboost_system.so

pacman -Q xfce4-meta
pacman -R xorg-server
pacman -R -sc xorg-server

passwd root

nano /etc/udisks2/udisks2.conf
udisksctl status
udisksctl info -b /dev/sdb1
nano /etc/udisks2/mount_options.conf
cat /proc/partitions

systemctl start tor
systemctl enable tor
systemctl status tor

lsusb --help
lsusb -v
lsmod
modprobe usbnet
modprobe rtl8150
busybox ifconfig
ip link

mkdir /srv/packages/
cd /srv/packages/
nano /etc/makepkg.conf
nano /etc/pacman.conf
repo-add --new local-aur.db.tar.zst
chown penguin:penguin /srv/packages/ /srv/packages/local-aur.db.tar.zst
pacman -S --needed git base-devel

nano /etc/default/grub

swapon --help
swapon --show

pacman -Syu zram-generator
systemctl enable zram-generator
systemctl start zram-generator
nano /etc/systemd/zram-generator.conf

chown penguin:penguin /home/penguin/.cache/ccache/

nano /etc/pacman.d/mirrorlist

tmux
umount /home/penguin/.cache/ccache
umount /var/tmp/
nano /etc/fstab

zramctl --help
zramctl -r /dev/zram1
zramctl --size 8G --algorithm zstd -f
zramctl --size 8G --algorithm zstd /dev/zram1
mkfs.ext2 -m 0 -b 4096 /dev/zram1
mount -a
mount

systemctl daemon-reload

systemctl restart systemd-zram-setup@zram1
systemctl status
systemctl restart systemd-udevd

systemctl restart gpm
systemctl reboot
systemctl poweroff
systemctl suspend

EDITOR=nano mc --nomouse

mount -nio remount,rw /run/media/penguin/rootfs/; sleep 40; mount -nio remount,ro /run/media/penguin/rootfs/
