let
  lib = import ../../../lib;
in
lib.importModules [
  "desktop/audio/pavucontrol"
]
