{ pkgs, ... }:
{

  programs.kitty = {
    enable = true;
    font.name = "SF Pro";
    font.size = 10;
    themeFile = "Atom";
    extraConfig = ''
      background_opacity 0.8
      confirm_os_window_close 0
    '';
  };

}
