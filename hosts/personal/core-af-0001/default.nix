{config, pkgs, ... }:{
 
 # Options

 nixpkgs.config.allowUnfree = true;

 # Imports

 imports = [
  ./hardware.nix
  ./system.nix
  ./disko.nix
  ./firewall.nix

  ../../../users/core/default.nix
  ../../../users/alpha/default.nix

  ../../../modules/security/sops.nix 
  ../../../modules/security/gnome-keyring.nix
  ../../../modules/security/polkit.nix
  ../../../modules/security/password-managers/keepassxc.nix

  ../../../modules/social/xmpp/gajim.nix
  ../../../modules/social/xmpp/dino.nix
  ../../../modules/social/mumble.nix
  ../../../modules/social/vesktop.nix
  
  ../../../modules/web-browser/librewolf.nix
  ../../../modules/web-browser/tor-browser.nix
  
  ../../../modules/media/players/mpv.nix
  ../../../modules/media/streaming/obs-studio.nix 
  ../../../modules/media/images/feh.nix
  ../../../modules/media/reading/foliate.nix
  ../../../modules/media/reading/calibre.nix
  
  ../../../modules/screenshot/flameshot.nix
  
  ../../../modules/services/dbus.nix
  ../../../modules/services/gvfs.nix
  ../../../modules/services/udisks.nix
  ../../../modules/services/syncthing.nix
  ../../../modules/services/rustdesk.nix
  ../../../modules/services/xdg-portals.nix
  ../../../modules/services/searxng.nix
  ../../../modules/services/tumbler.nix

  ../../../modules/audio/pipewire.nix
  ../../../modules/audio/pavucontrol.nix
  ../../../modules/audio/qpwgraph.nix
  ../../../modules/audio/pwvucontrol.nix
  ../../../modules/audio/helvum.nix
  ../../../modules/audio/cava.nix

  #../../../modules/desktop/windowmanager/i3.nix
  ../../../modules/desktop/windowmanager/hyprland.nix
  ../../../modules/desktop/displaymanager/ly.nix
  #../../../modules/desktop/tools/rofi.nix
  #../../../modules/desktop/tools/lxrandr.nix
  ../../../modules/desktop/tools/waybar.nix
  ../../../modules/desktop/tools/fuzzel.nix
  #../../../modules/desktop/tools/swaync.nix
  ../../../modules/desktop/tools/swaybg.nix
  ../../../modules/desktop/tools/hypridle.nix
  ../../../modules/desktop/tools/hyprlock.nix
  ../../../modules/desktop/tools/hyprpaper.nix
  ../../../modules/desktop/tools/hyprpolkitagent.nix
  ../../../modules/desktop/tools/cliphist.nix
  ../../../modules/desktop/tools/grim.nix
  ../../../modules/desktop/tools/slurp.nix
  ../../../modules/desktop/tools/wl-clipboard.nix
  #../../../modules/desktop/tools/nwg-displays.nix
  ../../../modules/desktop/tools/wdisplays.nix
  ../../../modules/desktop/tools/nwg-look.nix
  ../../../modules/desktop/tools/playerctl.nix
  ../../../modules/desktop/tools/brightnessctl.nix
  ../../../modules/desktop/tools/dunst.nix

  ../../../modules/utilities/emacs.nix
  ../../../modules/utilities/qbittorrent.nix
  ../../../modules/utilities/archive-software.nix
  ../../../modules/utilities/localsend.nix
  ../../../modules/utilities/freecad.nix
  ../../../modules/utilities/compatibility/appimage-run.nix
  ../../../modules/utilities/compatibility/nix-ld.nix
  #../../../modules/utilities/compatibility/nix-alien.nix
  ../../../modules/utilities/file-manager/thunar.nix
  ../../../modules/utilities/text-editors/mousepad.nix
  ../../../modules/utilities/terminal-emulators/alacritty.nix
  ../../../modules/utilities/multiplexers/zellij.nix
  ../../../modules/utilities/package-managers/flatpak.nix
  ../../../modules/utilities/office/libreoffice.nix
  ../../../modules/utilities/office/onlyoffice.nix
  ../../../modules/utilities/office/okular.nix
  ../../../modules/utilities/llms/llama-cpp.nix
  
  ../../../modules/development/java/all-temurin-jres.nix
  
  ../../../modules/virtualization/virt-manager.nix
  ../../../modules/virtualization/qemu.nix

  ../../../modules/containers/podman.nix
  ../../../modules/containers/distrobox.nix

  ../../../modules/gaming/launchers/lutris.nix
  ../../../modules/gaming/launchers/heroic.nix
  ../../../modules/gaming/overlays/mangohud.nix
  ../../../modules/gaming/stores/steam.nix
  ../../../modules/gaming/compatibility/wine.nix
  ../../../modules/gaming/compatibility/installers/protonplus.nix
  ../../../modules/gaming/compatibility/installers/protonup-qt.nix
  
  ../../../modules/networking/cloudflare-warp.nix
  ../../../modules/networking/dns.nix
  ../../../modules/networking/tor.nix
  ../../../modules/networking/networkmanager.nix

  ../../../modules/fonts/jetbrains-mono-nerdfonts.nix
  ../../../modules/fonts/windows-fonts.nix
 ];
 
 # Variables
 
 custom.flatpak.packages = [
   "io.github.diegopvlk.Tomatillo"
   "com.ktechpit.whatsie"
   "io.freetubeapp.FreeTube"
   "org.gnome.clocks"
 ];

 custom.xdg.portals = {
   implementations = with pkgs; [
     xdg-desktop-portal-hyprland
     xdg-desktop-portal-gtk
   ];
 
   config = {
     hyprland.default = [
       "hyprland"
       "gtk"
     ];
 
     hyprland."org.freedesktop.impl.portal.FileChooser" = [
       "gtk"
     ];
   };
 };


}
