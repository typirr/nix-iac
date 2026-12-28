let
  lib = import ../../../lib;
in
lib.importModules [
  "core/security/gnome-keyring"
]
