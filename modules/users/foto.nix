{ config, pkgs, ... }:
{

  sops.secrets = {
    user-foto-password = {
      key = "user/foto/password";
    };
  };

  users.users.foto = {
    isNormalUser = true;
    extraGroups = [
      "users"
      "video"
    ];
    hashedPasswordFile = config.sops.secrets.user-foto-password.path;
  };

}
