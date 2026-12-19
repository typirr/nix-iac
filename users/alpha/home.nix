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
    ../../dotfiles/nord1/i3/i3status-config;
  home.file.".config/alacritty/alacritty.toml".source = 
    ../../dotfiles/nord1/alacritty/alacritty.toml;
  home.file.".config/i3/config".source = 
    ../../dotfiles/nord1/i3/i3-config; 
  home.file.".config/sway/config".source = 
    ../../dotfiles/nord1/sway/sway-config;
  home.file.".config/rofi/config.rasi".source =
    ../../dotfiles/nord1/rofi/config.rasi;
  home.file.".config/hypr/hyprland.conf".source =
    ../../dotfiles/nord1/hypr/hyprland.conf;
  home.file.".config/hypr/hypridle.conf".source =
    ../../dotfiles/nord1/hypr/hypridle.conf;
  home.file.".config/hypr/hyprlock.conf".source =
    ../../dotfiles/nord1/hypr/hyprlock.conf;
  home.file.".config/hypr/hyprpaper.conf".source =
    ../../dotfiles/nord1/hypr/hyprpaper.conf;
  home.file.".config/hypr/wall1.png".source =
    ../../dotfiles/nord1/walls/wall1.png;
  home.file.".config/waybar/config".source =
    ../../dotfiles/nord1/waybar/config.jsonc;
  home.file.".config/waybar/style.css".source =
    ../../dotfiles/nord1/waybar/style.css;
  home.file.".config/fuzzel/fuzzel.ini".source =
    ../../dotfiles/nord1/fuzzel/fuzzel.ini;
  home.file.".config/swaync/config.json".source =
    ../../dotfiles/nord1/swaync/config.json;
  home.file.".config/swaync/style.css".source =
    ../../dotfiles/nord1/swaync/style.css;
  home.file.".config/gtk-4.0/settings.ini".source =
    ../../dotfiles/nord1/gtk-4.0/settings.ini;
  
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
