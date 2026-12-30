let
  lib = import ../../lib;
in
{ ... }:{

  # Options

  nixpkgs.config.allowUnfree = true;

  # Imports

  imports = [
    ./hardware.nix
    ./system.nix
    ./disko.nix
    ./firewall.nix
    ./desktop.nix

    ../../users/core/default.nix
    ../../users/alpha/default.nix
  ] ++ lib.profilePaths [
    # Core - security
    "core/security/gnome-keyring"
    "core/security/polkit"
    "core/security/soteria-polkit"
    "core/security/keepassxc"

    # Core - services
    "core/services/dbus"
    "core/services/gvfs"
    "core/services/udisks"
    "core/services/syncthing"
    "core/services/rustdesk"
    "core/services/xdg-portals"
    "core/services/searxng"
    "core/services/tumbler"

    # Core - networking
    "core/networking/cloudflare-warp"
    "core/networking/dns"
    "core/networking/tor"
    "core/networking/networkmanager"

    # Core - virtualisation
    "core/virtualisation/virt-manager"
    "core/virtualisation/qemu"
    "core/virtualisation/podman"
    "core/virtualisation/distrobox"

    # Desktop - chosen window manager / display manager
    "desktop/window-managers/hyprland"
    "desktop/display-managers/ly"

    # Desktop - tools
    "desktop/tools/flameshot"
    "desktop/tools/waybar"
    "desktop/tools/fuzzel"
    "desktop/tools/swaybg"
    "desktop/tools/hypridle"
    "desktop/tools/hyprlock"
    "desktop/tools/hyprpaper"
    "desktop/tools/cliphist"
    "desktop/tools/grim"
    "desktop/tools/slurp"
    "desktop/tools/wl-clipboard"
    "desktop/tools/wdisplays"
    "desktop/tools/nwg-look"
    "desktop/tools/playerctl"
    "desktop/tools/brightnessctl"
    "desktop/tools/dunst"

    # Desktop - audio
    "desktop/audio/pipewire"
    "desktop/audio/pavucontrol"
    "desktop/audio/qpwgraph"
    "desktop/audio/pwvucontrol"
    "desktop/audio/helvum"
    "desktop/audio/cava"

    # Desktop - fonts
    "desktop/fonts/jetbrains-mono-nerdfonts"
    "desktop/fonts/windows-fonts"

    # Applications - browsers
    "applications/browsers/librewolf"
    "applications/browsers/tor-browser"

    # Applications - communication
    "applications/communication/gajim"
    "applications/communication/dino"
    "applications/communication/mumble"
    "applications/communication/vesktop"
    "applications/communication/kde-connect"

    # Applications - media
    "applications/media/mpv"
    "applications/media/obs-studio"
    "applications/media/kdenlive"
    "applications/media/feh"
    "applications/media/foliate"
    "applications/media/calibre"
    
    # Applications - Graphics
    "applications/graphics/krita"
    "applications/graphics/gimp"
    
    # Applications - office
    "applications/office/libreoffice"
    "applications/office/onlyoffice"
    "applications/office/okular"

    # Applications - development
    "applications/development/all-temurin-jres"
    "applications/development/opencode"

    # Applications - utilities
    "applications/utilities/emacs"
    "applications/utilities/qbittorrent"
    "applications/utilities/archive-software"
    "applications/utilities/localsend"
    "applications/utilities/freecad"
    "applications/utilities/compatibility/appimage-run"
    "applications/utilities/compatibility/nix-ld"
    "applications/utilities/thunar"
    "applications/utilities/mousepad"
    "applications/utilities/alacritty"
    "applications/utilities/zellij"
    "applications/utilities/flatpak"
    "applications/utilities/llama-cpp"
    "applications/utilities/tree"
    "applications/utilities/android-tools"
    "applications/utilities/essentials"

    # Applications - gaming
    "applications/gaming/launchers/lutris"
    "applications/gaming/launchers/heroic"
    "applications/gaming/tools/gamemode"
    "applications/gaming/tools/mangohud"
    "applications/gaming/stores/steam"
    "applications/gaming/compatibility/wine"
    "applications/gaming/compatibility/protonplus"
    "applications/gaming/compatibility/protonup-qt"
  ];

}
