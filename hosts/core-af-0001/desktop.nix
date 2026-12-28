{ pkgs, ... }:{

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
