let
  lib = import ../../../lib;
in
lib.importModules [
  "applications/communication/mumble"
]
