{ inputs, pkgs, ... }: {
  imports = [ inputs.umbriel.homeModules.default ];

  home.packages = with pkgs; [
    kitty
  ];

  programs.umbriel = {
    enable = true;
    # settings = {
    #   general.autostart = [ "noctalia" ];
    #   layout.gap = 5;
    #   input.keyboard.layout = "de";
    #   keybinds = {
    #     "Mod+Return" = "spawn kitty";
    #     "Mod+Q" = "window-close";
    #     "Mod" = "spawn noctalia msg panel-toggle launcher";
    #   };
    # };
  };
}
