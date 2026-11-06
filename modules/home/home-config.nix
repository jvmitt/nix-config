{
  config,
  pkgs,
  inputs,
  username,
  userpfp,
  wallpaper,
  ...
}:
{

  imports = [
    ./genvs/i3wm/config.nix
    ./genvs/swaywm/config.nix
    ./waybar/waybar.nix
    ./wofi/wofi.nix
    ./gtk.nix
    ./dconf.nix
    ./kitty.nix
    ./editors/doom-emacs/default.nix
    ./editors/nvf.nix
  ];

  xdg.userDirs.enable = false;

  home = {
    username = "${username}";
    file.".face".source = "${userpfp}";
    homeDirectory = "/home/${username}";
    stateVersion = "26.05";

    packages = with pkgs; [
      brightnessctl
      hyprpaper
      hyprshot
      hyprland-qtutils
      libsForQt5.qtstyleplugins
      libsForQt5.qt5ct
      bibata-cursors
    ];

    sessionVariables = {
      NIXOS_OZONE_WL = "1";
      GTK_USE_PORTAL = "1";
      GTK_THEME = "Nordic-darker";
    };

    pointerCursor = {
      enable = true;
      gtk.enable = true;
      package = pkgs.bibata-cursors;
      name = "Bibata-Original-Classic";
      size = 8;
    };

  };

}
