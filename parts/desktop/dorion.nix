{
  # Cliente do Discord em Tauri (WebKitGTK), mais leve que o Electron. Substitui o
  # pacote discord, quebrado na 1.0.171 do nixpkgs (NixOS/nixpkgs#587050).
  flake.modules.homeManager.dorion = {pkgs, ...}: {
    home.packages = [pkgs.dorion];
  };
}
