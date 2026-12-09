{
  inputs,
  config,
  ...
}: let
  inherit (config.flake.modules) nixos homeManager;
in {
  flake.nixosConfigurations.ferps-work = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = {inherit inputs;};
    modules = [
      # Configuração anterior ao padrão dendrítico, migrada aos poucos para parts/
      ../../hosts/ferps-work/hardware-configuration.nix
      ../../hosts/ferps-work/configuration.nix

      nixos.home-manager
      nixos.fish
      nixos.hyprland
      {
        home-manager.users.ferps.imports = [
          ../../home/work-home.nix
          homeManager.fish
          homeManager.dur-wallpaper
          homeManager.dorion
        ];
      }
    ];
  };
}
