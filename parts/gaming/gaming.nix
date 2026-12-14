{
  # Otimizações para jogos. GameMode aumenta a prioridade do jogo e pede o governor
  # performance enquanto ele roda; MangoHud mostra FPS e uso de CPU e GPU. O tearing
  # (vsync desligado) é a regra `immediate` do hyprland.lua.
  flake.modules.nixos.gaming = {pkgs, ...}: {
    programs.gamemode = {
      enable = true;
      settings.general.renice = 10;
    };
    programs.gamescope = {
      enable = true;
      capSysNice = true;
    };

    users.users.ferps.extraGroups = ["gamemode"];

    environment.systemPackages = [pkgs.vintagestory];
  };

  flake.modules.homeManager.gaming = {pkgs, ...}: {
    programs.mangohud = {
      enable = true;
      settings = {
        # Começa escondido; Shift direito + F12 mostra e esconde
        no_display = true;
        # O canto superior direito é o minimapa do Vintage Story
        position = "bottom-right";
        fps = true;
        frametime = true;
        cpu_stats = true;
        cpu_temp = true;
        gpu_stats = true;
        gpu_temp = true;
        ram = true;
        vram = true;
      };
    };

    # Mesmo nome do .desktop do pacote, então este substitui o original no menu
    xdg.desktopEntries.vintagestory = {
      name = "Vintage Story";
      comment = "Innovate and explore in a sandbox world";
      # O MangoHud lê a GPU NVIDIA pela libnvidia-ml, que só é achada por este caminho
      exec = "env LD_LIBRARY_PATH=/run/opengl-driver/lib gamemoderun mangohud vintagestory";
      icon = "vintagestory";
      categories = ["Game"];
    };
  };
}
