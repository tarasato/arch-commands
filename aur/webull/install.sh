sudo pacman -S --needed base-devel pacman-contrib
sudo pacman -Fy

source PKGBUILD
updpkgsums
ar p webull-$pkgver.deb control.tar.xz | tar xJO ./control
ar p webull-$pkgver.deb data.tar.xz | tar tJ | less

makepkg -fs
mkdir -p /tmp/t
bsdtar -xf src/data.tar.xz -C /tmp/t
export LD_LIBRARY_PATH=/tmp/t/usr/local/WebullDesktop
ldd /tmp/t/usr/local/WebullDesktop/WebullDesktop | grep "not found"
unset LD_LIBRARY_PATH
rm -rf /tmp/t
sudo pacman -U webull-desktop-*.pkg.tar.zst