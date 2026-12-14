{
  inputs,
  config,
  ...
}: let
  inherit (config.flake.modules) nixos homeManager;
in {
  flake.nixosConfigurations.ferps-home = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = {inherit inputs;};
    modules = [
      # Configuração anterior ao padrão dendrítico, migrada aos poucos para parts/
      ../../hosts/ferps-home/hardware-configuration.nix
      ../../hosts/ferps-home/configuration.nix

      nixos.home-manager
      nixos.fish
      nixos.hyprland
      nixos.gaming
      {
        home-manager.users.ferps.imports = [
          ../../home/ferps-home.nix
          homeManager.fish
          homeManager.dur-wallpaper
          homeManager.dorion
          homeManager.gaming
        ];
      }
    ];
  };
}
