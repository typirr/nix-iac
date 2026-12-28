let
  lib = import ../lib;
in
lib.importModules [
  # Window managers
  # "desktop/window-managers/i3"
  "desktop/window-managers/hyprland"

  # Display managers
  "desktop/display-managers/ly"

  # Desktop tools
  "desktop/tools/flameshot"
  # "desktop/tools/rofi"
  # "desktop/tools/lxrandr"
  "desktop/tools/waybar"
  "desktop/tools/fuzzel"
  # "desktop/tools/swaync"
  "desktop/tools/swaybg"
  "desktop/tools/hypridle"
  "desktop/tools/hyprlock"
  "desktop/tools/hyprpaper"
  "desktop/tools/cliphist"
  "desktop/tools/grim"
  "desktop/tools/slurp"
  "desktop/tools/wl-clipboard"
  # "desktop/tools/nwg-displays"
  "desktop/tools/wdisplays"
  "desktop/tools/nwg-look"
  "desktop/tools/playerctl"
  "desktop/tools/brightnessctl"
  "desktop/tools/dunst"

  # Audio
  "desktop/audio/pipewire"
  "desktop/audio/pavucontrol"
  "desktop/audio/qpwgraph"
  "desktop/audio/pwvucontrol"
  "desktop/audio/helvum"
  "desktop/audio/cava"

  # Fonts
  "desktop/fonts/jetbrains-mono-nerdfonts"
  "desktop/fonts/windows-fonts"
]
