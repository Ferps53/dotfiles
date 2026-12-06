{inputs, ...}: {
  # Habilita flake.modules.<classe>.<nome>, onde cada funcionalidade publica
  # suas partes de NixOS (nixos) e de Home Manager (homeManager).
  imports = [inputs.flake-parts.flakeModules.modules];

  systems = ["x86_64-linux"];
}
