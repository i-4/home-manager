{ pkgs, ... }: {
  programs.tmux = {
    enable = true;

    mouse = true;

    keyMode = "vi";

    terminal = "screen-256color";

    extraConfig = ''
      set -g history-limit 100000

      # split
      bind | split-window -h
      bind - split-window -v

      # reload
      bind r source-file ~/.config/tmux/tmux.conf

      # vim-like pane move
      bind h select-pane -L
      bind j select-pane -D
      bind k select-pane -U
      bind l select-pane -R
    '';
  };
}

