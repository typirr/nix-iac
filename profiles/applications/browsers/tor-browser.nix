let
  lib = import ../../../lib;
in
lib.importModules [
  "applications/browsers/tor-browser"
]
