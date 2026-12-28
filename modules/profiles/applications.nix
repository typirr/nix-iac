let
  lib = import ../lib;
in
lib.importModules [
  # Browsers
  "applications/browsers/librewolf"
  "applications/browsers/tor-browser"

  # Communication
  "applications/communication/gajim"
  "applications/communication/dino"
  "applications/communication/mumble"
  "applications/communication/vesktop"
  "applications/communication/kde-connect"

  # Media
  "applications/media/mpv"
  "applications/media/obs-studio"
  "applications/media/feh"
  "applications/media/foliate"
  "applications/media/calibre"

  # Office
  "applications/office/libreoffice"
  "applications/office/onlyoffice"
  "applications/office/okular"

  # Development
  "applications/development/all-temurin-jres"
  "applications/development/opencode"

  # Utilities
  "applications/utilities/emacs"
  "applications/utilities/qbittorrent"
  "applications/utilities/archive-software"
  "applications/utilities/localsend"
  "applications/utilities/freecad"
  "applications/utilities/compatibility/appimage-run"
  "applications/utilities/compatibility/nix-ld"
  # "applications/utilities/compatibility/nix-alien"
  "applications/utilities/thunar"
  "applications/utilities/mousepad"
  "applications/utilities/alacritty"
  "applications/utilities/zellij"
  "applications/utilities/flatpak"
  "applications/utilities/llama-cpp"
  "applications/utilities/tree"
  "applications/utilities/android-tools"
  "applications/utilities/essentials"
]
