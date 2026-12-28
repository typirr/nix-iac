let
  lib = import ../lib;
in
lib.importModules [
  "applications/gaming/launchers/lutris"
  "applications/gaming/launchers/heroic"
  "applications/gaming/tools/gamemode"
  "applications/gaming/tools/mangohud"
  "applications/gaming/stores/steam"
  "applications/gaming/compatibility/wine"
  "applications/gaming/compatibility/protonplus"
  "applications/gaming/compatibility/protonup-qt"
]
