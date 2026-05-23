{ config, pkgs, ... }:

{
  imports = [
    ./neovim.nix
    ./tmux.nix
  ];
  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;
  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "kazushi";
  home.homeDirectory = "/home/kazushi";

  home.stateVersion = "25.11"; # Please read the comment before changing.

  home.packages = with pkgs; [
    gcc
    gdb
    gnumake
    nodejs_24

    # Nix LSP Format
    nil
    nixfmt

    # Rust
    rustc
    cargo
    rust-analyzer
    rustfmt
    clippy
  ];

  home.file = {
    ".config/nvim".source = ./nvim;
  };

  home.sessionVariables = {
    # EDITOR = "emacs";
  };

  programs.git = {
    enable = true;
    settings.user = {
      name = "issei.hirai";
      email = "issei4869hirai@gmail.com";
    };
  };
}
