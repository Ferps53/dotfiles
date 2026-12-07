{
  # Sistema: o compositor, o portal e as ferramentas do ecossistema hypr. A config
  # em Lua (.config/hypr/hyprland.lua) continua chegando à home pelo Stow.
  flake.modules.nixos.hyprland = {pkgs, ...}: {
    programs.hyprland.enable = true;

    xdg.portal = {
      enable = true;
      extraPortals = [pkgs.xdg-desktop-portal-gtk];
    };

    environment = {
      systemPackages = with pkgs; [
        hyprlock
        hyprshot
        hypridle
        hyprpolkitagent
      ];

      # Expõe o share/hypr do pacote, onde fica o hyprland.lua de exemplo
      pathsToLink = ["/share/hypr"];
    };
  };
}
