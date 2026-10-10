{ pkgs, ... }:
{
  services = {
    udisks2.enable = true;
    gvfs.enable = true;
    printing.enable = true;
    libinput.enable = true;
  };
  programs = {
    mtr.enable = true;
    gnupg.agent = {
      enable = true;
      enableSSHSupport = false;
    };
  };

  services.udev.extraRules = ''
    ATTRS{idVendor}=="0483", ATTRS{idProduct}=="3748", MODE="0666"
  '';

  environment.systemPackages = with pkgs; [
    probe-rs-tools
  ];

}
