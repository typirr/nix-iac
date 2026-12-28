{ pkgs, ... }:

{
  home.username = "alpha";
  home.homeDirectory = "/home/alpha";
  programs.bash.shellAliases = {
    fetch = "fastfetch";
    rebuild = "sudo nixos-rebuild switch --flake /etc/nixos";
  };
  programs.starship = {
    enable = true;
    enableBashIntegration = true;
    presets = [ "nerd-font-symbols" ];
    settings = {
      scan_timeout = 100;
    };
  };
  home.file.".config/i3status/config".source =
    ../../dotfiles/nord/i3status/config;
  home.file.".config/alacritty/alacritty.toml".source =
    ../../dotfiles/nord/alacritty/alacritty.toml;
  home.file.".config/i3/config".source =
    ../../dotfiles/nord/i3/config;
  home.file.".config/sway/config".source =
    ../../dotfiles/nord/sway/config;
  home.file.".config/rofi/config.rasi".source =
    ../../dotfiles/nord/rofi/config.rasi;
  home.file.".config/hypr/hypridle.conf".source =
    ../../dotfiles/nord/hyprland/hypridle.conf;
  home.file.".config/hypr/hyprlock.conf".source =
    ../../dotfiles/nord/hyprland/hyprlock.conf;
  home.file.".config/hypr/hyprpaper.conf".source =
    ../../dotfiles/nord/hyprland/hyprpaper.conf;
  home.file.".config/waybar/config".source =
    ../../dotfiles/nord/waybar/config.jsonc;
  home.file.".config/waybar/style.css".source =
    ../../dotfiles/nord/waybar/style.css;
  home.file.".config/fuzzel/fuzzel.ini".source =
    ../../dotfiles/nord/fuzzel/fuzzel.ini;
  home.file.".config/swaync/config.json".source =
    ../../dotfiles/nord/swaync/config.json;
  home.file.".config/swaync/style.css".source =
    ../../dotfiles/nord/swaync/style.css;
  
  home.packages = [
    pkgs.ripgrep
    pkgs.fd
    pkgs.btop
    pkgs.bat
    pkgs.eza
    pkgs.fzf
    pkgs.git
    pkgs.jq
    pkgs.fastfetch
    pkgs.vim

    pkgs.nordic
    pkgs.yaru-theme
    pkgs.papirus-icon-theme
  ];

  programs.bash.enable = true;
  programs.neovim = {
  enable = true;

  plugins = with pkgs.vimPlugins; [
    nord-nvim
    nvim-treesitter
  ];

  initLua = ''
    vim.opt.number = true
    vim.opt.relativenumber = true
    vim.opt.termguicolors = true

    vim.cmd("colorscheme nord")
     '';
   };

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
      gtk-theme = "Nordic";
      icon-theme = "Papirus-Dark";
     # cursor-theme = "Nordic-cursors";
    };
  };

  gtk = {
    enable = true;
    theme = {
      name = "Nordic";
      package = pkgs.nordic;
    };
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
    cursorTheme = {
      name = "Nordic-cursors";
      package = pkgs.nordic;
      size = 24;
    };
  };

  qt = {
    enable = true;
    platformTheme.name = "gtk3";
    style.name = "kvantum";
    kvantum = {
      enable = true;
      settings.General.theme = "Nordic";
      themes = [ pkgs.nordic ];
    };
  };

    xdg = {
    enable = true;

    userDirs = {
      enable = true;
      createDirectories = true;
    };

    mimeApps.enable = true;
  };

  home.stateVersion = "26.05";
}
