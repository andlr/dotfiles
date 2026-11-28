{ self, inputs, ... }: {

  flake.nixosConfigurations.alVb = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.core
      self.nixosModules.alVbConfiguration
    ];
  };

}
