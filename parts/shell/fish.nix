{
  # Sistema: o fish é o shell de login, então precisa existir fora do Home
  # Manager (vendor completions, /etc/shells e as variáveis do NixOS).
  flake.modules.nixos.fish = {pkgs, ...}: {
    programs.fish.enable = true;
    users.users.ferps.shell = pkgs.fish;
  };

  # Usuário: substitui o ~/.config/fish montado à mão com fisher e Oh My Fish.
  flake.modules.homeManager.fish = {pkgs, ...}: {
    programs.fish = {
      enable = true;

      plugins = [
        {
          name = "bobthefish";
          inherit (pkgs.fishPlugins.bobthefish) src;
        }
      ];
    };
  };
}
