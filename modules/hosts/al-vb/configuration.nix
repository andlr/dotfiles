{ self, inputs, ... }: {

  flake.nixosModules.alVbConfiguration =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      imports = [
        self.nixosModules.alVbHardware
        self.nixosModules.niri
      ];

      boot.loader.systemd-boot.enable = true;
      boot.loader.efi.canTouchEfiVariables = true;
      boot.kernelPackages = pkgs.linuxPackages_latest;

      networking.hostName = "al-vb";
      networking.hosts = {
        "192.168.50.2" = [ "fw.internal" ];
      };

      system.stateVersion = "26.05";
    };

}
