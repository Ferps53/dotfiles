{
  # Wallpaper: a mesma animação do ly, tocada pelo durdraw num painel de fundo do
  # kitty, um por monitor. O hyprland.lua chama `dur-wallpaper` no hyprland.start.
  flake.modules.homeManager.dur-wallpaper = {
    pkgs,
    osConfig,
    ...
  }: let
    # O .dur é de 256 cores e só usa os índices 17, 53, 98, 96 e 60. No TTY o kernel
    # reduz cada um a uma das 16 cores do console.colors, e é isso que deixa o ly azul.
    # O kitty recebe os mesmos tons, então a paleta do ly vale também aqui.
    console = i: "#" + builtins.elemAt osConfig.console.colors i;
  in {
    home.packages = [
      (pkgs.writeShellApplication {
        name = "dur-wallpaper";
        runtimeInputs = with pkgs; [durdraw jq kitty gawk procps];
        text = ''
          # 240 colunas de 7 px com font_size 9. O durdraw desenha a partir do canto
          # superior esquerdo, então o recuo à esquerda é o que centraliza a animação.
          anim_width_px=1680

          pkill -f 'kitten panel --edge=background' || true

          hyprctl monitors -j | jq -r '.[] | "\(.name) \(.width) \(.scale)"' |
            while read -r name width scale; do
              # window_padding_width é em pt: 1 px = 0,75 pt
              pad_pt=$(awk -v w="$width" -v s="$scale" -v a="$anim_width_px" \
                'BEGIN { p = (w / s - a) / 2 * 0.75; print (p > 0 ? int(p) : 0) }')

              kitty +kitten panel --edge=background --output-name="$name" \
                -o font_size=9 -o background_opacity=1 \
                -o background=${console 0} -o color0=${console 0} \
                -o color17=${console 4} -o color53=${console 5} -o color98=${console 13} \
                -o color96=${console 7} -o color60=${console 7} \
                -o "window_padding_width=0 0 0 $pad_pt" \
                durdraw -x 999999 -p ${../../modules/ly/blackhole-macchiato.dur} &
            done
        '';
      })
    ];
  };
}
