{
  lib,
  pkgs,
  ...
}:
{
  home.packages = with pkgs; [
    cargo
    clippy
    nil
    nixfmt
    rust-analyzer
    rustc
    typos
    typos-lsp
  ];

  programs.zed-editor = {
    enable = true;
    extensions = [
      "catppuccin"
      "catppuccin-icons"
      "gdscript"
      "gleam"
      "justfile"
      "nix"
      "toml"
      "typos"
      "vhs"
    ];
    userKeymaps = [
      {
        context = "Editor && edit_prediction";
        bindings = {
          "tab" = "editor::AcceptEditPrediction";
          "alt-l" = null;
        };
      }
      {
        context = "Editor && (edit_prediction && (showing_completions || in_leading_whitespace))";
        bindings = {
          "alt-tab" = "editor::AcceptEditPrediction";
          "alt-l" = null;
        };
      }
    ];
    userSettings = {
      features = {
        copilot = false;
      };
      telemetry = {
        metrics = false;
      };
      vim_mode = false;

      terminal = {
        alternate_scroll = "off";
        blinking = "off";
        copy_on_select = false;
        dock = "bottom";
        env = {
          TERM = "ghostty";
        };
        line_height = "comfortable";
        option_as_meta = false;
        button = false;
        shell = "system";
        toolbar = {
          title = true;
        };
        working_directory = "current_project_directory";
      };

      hour_format = "hour24";
      auto_update = false;
      base_keymap = "VSCode";
      theme = lib.mkForce {
        mode = "system";
        light = "Catppuccin Latte";
        dark = "Catppuccin Mocha";
      };
      soft_wrap = "editor_width";
      current_line_highlight = "line";
      show_whitespaces = "all";
      tabs = {
        file_icons = true;
        git_status = true;
      };
      indent_guides = {
        enabled = true;
        coloring = "indent_aware";
      };

      show_edit_predictions = true;
      features = {
        edit_prediction_provider = "zed";
      };

      lsp = import ./_lsp.nix;

      languages = {
        Nix = {
          language_servers = [ "nil" ];
        };
      };
    };
  };
}
