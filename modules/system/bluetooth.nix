{ config, pkgs, ... }:
{

  hardware.bluetooth.enable = true;
  services.pipewire.wireplumber.extraConfig."51-bluez-config" = {
    "monitor.bluez.properties" = {
      "bluez5.enable-sbc-xq" = true;
      "bluez5.enable-msbc" = true;
      "bluez5.enable-hw-volume" = true;
    };
  };

}
