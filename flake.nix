{
  description = "jvmitt multi-host nix-config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
    devshell = {
      url = "github:numtide/devshell";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    import-tree.url = "github:vic/import-tree";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    silentSDDM = {
      url = "github:uiriansan/SilentSDDM";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    doom-emacs = {
      url = "github:marienz/nix-doom-emacs-unstraightened";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nvf = {
      url = "github:notashelf/nvf";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  # Dendritic import-tree
  #outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);

  # TODO: ostracize this to the fucking moon after dendritic
  outputs =
    inputs@{
      self,
      nixpkgs,
      flake-parts,
      home-manager,
      sops-nix,
      silentSDDM,
      nvf,
      zen-browser,
      ...
    }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [
        # To import an internal flake module: ./other.nix
        # To import an external flake module:
        #   1. Add foo to inputs
        #   2. Add foo as a parameter to the outputs function
        #   3. Add here: foo.flakeModule

      ];
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
        "x86_64-darwin"
      ];
      perSystem =
        {
          config,
          self',
          inputs',
          pkgs,
          system,
          ...
        }:
        {
          # Per-system attributes can be defined here. The self' and inputs'
          # module parameters provide easy access to attributes of the same
          # system.

          # Equivalent to  inputs'.nixpkgs.legacyPackages.hello;
          packages.default = pkgs.hello;
        };
      flake = {
        # The usual flake attributes can be defined here, including system-
        # agnostic ones like nixosModule and system-enumerating ones, although
        # those are more easily expressed in perSystem.

        nixosModules = {

          # Home-manager & Home config
          home = import ./modules/home/home-manager.nix;
          home-config = import ./modules/home/home-config.nix;

          # Modules
          gnome = import ./modules/home/genvs/gnome/default.nix;
          plasma = import ./modules/home/genvs/plasma/default.nix;
          hyprland = import ./modules/home/genvs/hyprland/default.nix;
          i3wm = import ./modules/home/genvs/i3wm/default.nix;
          swaywm = import ./modules/home/genvs/swaywm/default.nix;
          fonts = import ./modules/system/fonts.nix;
          programs = import ./modules/programs/programs.nix;
          vscodium = import ./modules/programs/editors/vscodium.nix;
          qt = import ./modules/programs/qt.nix;
          steam = import ./modules/programs/steam.nix;
          virtualization = import ./modules/system/virtualization.nix;

          # Server Stuff
          adguardhome = import ./modules/server/adguardhome.nix;
          duckdns = import ./modules/server/duckdns.nix;
          nginx = import ./modules/server/nginx.nix;
          openssh = import ./modules/server/openssh.nix;
          samba = import ./modules/server/samba.nix;
          minecraft-server = import ./modules/server/minecraft-server.nix;
          motion = import ./modules/server/motion.nix;
          screen-off = import ./modules/server/screen-off.nix;
          tailscale-server = import ./modules/server/tailscale-server.nix;
          obsidian-server = import ./modules/server/obsidian-server.nix;
          syncthing = import ./modules/server/syncthing.nix;

          # Secrets/Cryptography
          sops = import ./modules/system/sops.nix;

          # System
          bash = import ./modules/system/bash.nix;
          uwsm = import ./modules/system/uwsm.nix;
          grub = import ./modules/system/bootloaders/grub.nix;
          sddm = import ./modules/system/display-managers/sddm.nix;
          greetd = import ./modules/system/display-managers/greetd.nix;
          nvidia = import ./modules/system/graphics/nvidia.nix;
          nvidia-nouveau = import ./modules/system/graphics/nvidia-nouveau.nix;
          bluetooth = import ./modules/system/bluetooth.nix;
          garbage-collector = import ./modules/system/garbage-collector.nix;
          io-utils = import ./modules/system/io-utils.nix;
          keyd = import ./modules/system/keyd.nix;
          optimization = import ./modules/system/optimization.nix;
          pipewire = import ./modules/system/pipewire.nix;
          power = import ./modules/system/power.nix;
          network = import ./modules/system/network/network.nix;
          localhost = import ./modules/system/network/localhost.nix;
          security = import ./modules/system/security.nix;
          timezone = import ./modules/system/timezone.nix;
          xdg = import ./modules/system/xdg.nix;
          xserver = import ./modules/system/xserver.nix;
          tailscale = import ./modules/system/network/tailscale.nix;
          zerotier = import ./modules/system/network/zerotier.nix;

          # Users
          user-jvs = import ./modules/users/jvs.nix;
          user-foto = import ./modules/users/foto.nix;

        };
        nixosConfigurations = {
          laptop = nixpkgs.lib.nixosSystem {
            system = "x86_64-linux";
            modules = with self.nixosModules; [
              ./modules/hosts/laptop/configuration.nix
              home-manager.nixosModules.home-manager
              sops-nix.nixosModules.sops
              home
              sddm
              uwsm
              i3wm
              swaywm
              steam
              bash
              network
              grub
              timezone
              xdg
              qt
              xserver
              security
              nvidia
              bluetooth
              garbage-collector
              io-utils
              keyd
              optimization
              pipewire
              power
              programs
              fonts
              virtualization
              tailscale
              zerotier
              syncthing
              user-jvs
              sops
            ];
            specialArgs = {
              system = "x86_64-linux";
              username = "jvs";
              inherit inputs;
            };
          };
          server = nixpkgs.lib.nixosSystem {
            system = "x86_64-linux";
            modules = with self.nixosModules; [
              ./modules/hosts/server/configuration.nix
              sops-nix.nixosModules.sops
              adguardhome
              bash
              grub
              duckdns
              nginx
              openssh
              samba
              io-utils
              tailscale-server
              minecraft-server
              timezone
              zerotier
              screen-off
              syncthing
              user-jvs
              user-foto
              sops
            ];
            specialArgs = {
              system = "x86_64-linux";
              username = "jvs";
              inherit inputs;
            };
          };
        };
      };
    };

}
