#!/bin/sh

set -e

setup-xorg-base

apk add --no-cache icewm picom alacritty gparted firefox

apk add --no-cache xfe-xfi ristretto flameshot gimp

apk add --no-cache xfe xfe-xfa xfe-xfw zathura zathura-pdf-poppler


# Development Suit (Zig, Go, Lua, TOML)
PLUGINS=$HOME/.config/lite-xl/plugins
mkdir -p $PLUGINS

apk add --no-cache lite-xl zig zls go gopls gcc musl-dev lua5.4 lua-language-server taplo gcompat

if ! command -v lpm >/dev/null 2>&1; then
  echo "! lpm not installed. Downloading..."
  ADDRESS="https://github.com/lite-xl/lite-xl-plugin-manager/releases/download/latest/lpm"
  ARCH=$(uname -m | sed 's/arm64/aarch64/')
  OS=$(uname | tr '[:upper:]' '[:lower:]')
  wget $ADDRESS.${ARCH}-${OS} -O lpm
  chmod +x lpm
  mv lpm /usr/local/bin/lpm
  unset ADDRESS ARCH OS
fi

lpm plugin install language_zig language_go language_toml lsp lintplus gofmt

cp scripts/init.lua $HOME/.config/lite-xl/init.lua

unset PLUGINS


DOWNLOADS=$HOME/Downloads
mkdir -p $DOWNLOADS
mkdir -p $HOME/Pictures


FONTS="$HOME/.local/share/fonts"
mkdir -p $FONTS

# Monospace Font + Hundreds and Thousands
wget -P $DOWNLOADS https://github.com/ryanoasis/nerd-fonts/releases/download/v3.5.1/JetBrainsMono.zip
unzip $DOWNLOADS/JetBrainsMono.zip -d $FONTS/JetBrainsMono

# Serif Fonts (Eurocentric)
unzip fonts/Gentium-7.000.zip -d $FONTS/

# Sans-Serif Font (Eurocentric)
unzip fonts/Andika-7.000.zip -d $FONTS/

# Sans fonts (Indic)
unzip fonts/Noto_Sans_Bengali.zip -d $FONTS/Noto_Sans_Bengali

# Serif fonts (Indic)
unzip fonts/Noto_Serif_Bengali.zip -d $FONTS/Noto_Serif_Bengali

fc-cache -fv
unset FONTS


CONFIG=$HOME/.config/alacritty
mkdir -p $CONFIG

cp configs/alacritty.toml $CONFIG/alacritty.toml

unset CONFIG


ICEWM="$HOME/.icewm"
mkdir -p $ICEWM

WALLPAPERS=$HOME/.local/share/wallpapers
mkdir -p $WALLPAPERS

cp alabastos.png $WALLPAPERS/alabastos.png

touch $ICEWM/prefoverride
cat << EOF > "$ICEWM/prefoverride"
DesktopBackgroundImage="$HOME/.local/share/wallpapers/alabastos.png"
DesktopBackgroundColor="rgb:00/00/00"
DesktopBackgroundScaled=1
DesktopBackgroundCenter=0
SmallIconSize=28
MenuIconSize=28

TaskBarShowCPUStatus=1
CPUStatusShowAcpiTemp=1
CPUStatusShowAcpiTempInGraph=1
EOF
unset WALLPAPERS

THEMES=$ICEWM/themes
mkdir -p $THEMES

tar -xzf themes/cupertino.tar.gz -C $THEMES
tar -xzf themes/cupertino-dark.tar.gz -C $THEMES

touch $ICEWM/theme
cat << EOF > "$ICEWM/theme"
Theme="Cupertino_Dark/default.theme"
EOF
unset THEMES

PICOM=$HOME/.config/picom
mkdir -p $PICOM
cp /etc/xdg/picom.conf.example $PICOM/picom.conf

touch $ICEWM/startup
cat << EOF > "$ICEWM/startup"
#!/bin/sh
picom -b --config $HOME/.config/picom/picom.conf &
EOF
chmod +x $ICEWM/startup
unset PICOM

unset ICEWM

touch $HOME/.xinitrc
cat << EOF > "$HOME/.xinitrc"
exec icewm-session
EOF

cd $HOME
echo "Welcome to Alabastos!"

startx
