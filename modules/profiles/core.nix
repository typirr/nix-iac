let
  lib = import ../lib;
in
lib.importModules [
  # Security
  "core/security/gnome-keyring"
  "core/security/polkit"
  "core/security/soteria-polkit"
  "core/security/keepassxc"

  # System services
  "core/services/dbus"
  "core/services/gvfs"
  "core/services/udisks"
  "core/services/syncthing"
  "core/services/rustdesk"
  "core/services/xdg-portals"
  "core/services/searxng"
  "core/services/tumbler"

  # Networking
  "core/networking/cloudflare-warp"
  "core/networking/dns"
  "core/networking/tor"
  "core/networking/networkmanager"

  # Virtualisation
  "core/virtualisation/virt-manager"
  "core/virtualisation/qemu"
  "core/virtualisation/podman"
  "core/virtualisation/distrobox"
]
