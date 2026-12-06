{
  config,
  pkgs,
  ...
}:
{
  home.file."${config.xdg.configHome}/nushell/nix-your-shell.nu".source =
    pkgs.nix-your-shell.generate-config "nu";

  programs = {
    nushell = {
      enable = true;
      # The config.nu can be anywhere you want if you like to edit your Nushell with Nu
      # configFile.source = ./.../config.nu;
      # for editing directly to config.nu
      extraConfig = ''

        # Only shows `fastfetch` if interactive terminal, not inside nix shell, and not inside zed or vscode editors
        # Note: ZED_FORCE_CLI_MODE is only set after starting Zed and is more reliable than TERM_PROGRAM
        if ($nu.is-interactive == true) and ("IN_NIX_SHELL" not-in $env) and ("TERM_PROGRAM" not-in $env or $env.TERM_PROGRAM != "zed" or $env.TERM_PROGRAM != "vscode") {
          fastfetch
        }

        # Common ls aliases and sort them by type and then name
        # Inspired by https://github.com/nushell/nushell/issues/7190
        def lla [...args] { ls -la ...(if $args == [] {["."]} else {$args}) | sort-by type name -i }
        def la  [...args] { ls -a  ...(if $args == [] {["."]} else {$args}) | sort-by type name -i }
        def ll  [...args] { ls -l  ...(if $args == [] {["."]} else {$args}) | sort-by type name -i }
        def l   [...args] { ls     ...(if $args == [] {["."]} else {$args}) | sort-by type name -i }

        # Disables intro banner
        $env.config.show_banner = false

        $env.EDITOR = "nvim"
        $env.PATH ++= ['~/.local/bin']

        # Sets default NixOS flake for `nh` to simplify command to `nh os switch`
        $env.NH_FLAKE = "/home/${config.home.username}/nixos"

        # Sets `nix` to use nushell instead of bash
        source nix-your-shell.nu

        mkdir ($nu.data-dir | path join "vendor/autoload")
        starship init nu | save -f ($nu.data-dir | path join "vendor/autoload/starship.nu")
      '';
    };
    carapace.enable = true;
    carapace.enableNushellIntegration = true;

    atuin.enable = true;

    starship = {
      enable = true;
      settings = {
        add_newline = true;
        character = {
          success_symbol = "[➜](bold green)";
          error_symbol = "[➜](bold red)";
        };
      };
    };
  };
}
