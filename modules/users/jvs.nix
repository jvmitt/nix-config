{ config, pkgs, ... }:
{

  sops.secrets = {
    user-jvs-password = {
      key = "user/jvs/password";
    };
  };

  users.users.jvs = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "users"
      "video"
      "plugdev"
      "dialout"
      "docker"
      "keyd"
    ];
    hashedPasswordFile = config.sops.secrets.user-jvs-password.path;
    shell = pkgs.bash;
  };

}
