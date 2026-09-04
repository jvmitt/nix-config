{ pkgs, username, ... }: {
  users.groups.keyd = { };
  users.users.${username}.extraGroups = [ "keyd" ];
  systemd.services.keyd.serviceConfig.CapabilityBoundingSet = [ "CAP_SETGID" ];
  environment.systemPackages = [ pkgs.keyd ];
  services.keyd = {
    enable = true;
    keyboards.default = {
      ids = [ "*" ];
      settings = {
        main = {
          #"leftalt+capslock" = "layer(meta)";
        };
      };
    };
  };
}
