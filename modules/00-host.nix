{ self, inputs, ... }: {

  flake.nixosConfigurations.angelique-pc = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.modules.nixos.host-imports
      ({ lib, ... }: {
        services.simple-nix-update-gui.flakeUri = lib.mkDefault "path:/home/puppy/repos/nix-flake";
        services.simple-nix-update-gui.clonePath = lib.mkDefault "/home/puppy/repos/nix-flake";
      })
    ];
  };

}
