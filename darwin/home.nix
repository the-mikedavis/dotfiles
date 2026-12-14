# Home-manager configuration for a macbook
{ pkgs, lib, config, machine, ... }:

let
  dirs = {
    defaults = ../defaults;
    colorschemes = ../colorschemes;
    overlays = ../overlays;
  };

  configs = {
    fish = import (dirs.defaults + /fish) { inherit pkgs; };
    ssh = import (dirs.defaults + /ssh);
    git = import (dirs.defaults + /git) { inherit pkgs; } machine;
    sway = import (dirs.defaults + /sway) { inherit pkgs; };
    kitty = import (dirs.defaults + /kitty);
    firefox = import (dirs.defaults + /firefox) { inherit pkgs; };
    fzf = import (dirs.defaults + /fzf);
    lazygit = import (dirs.defaults + /lazygit);
  };
in
{
  home.stateVersion = "22.05";

  # fish shell
  programs.fish = {
    enable = true;
    package = pkgs.fish;
  } // configs.fish;

  programs.gh = {
    enable = true;
    settings = {
      editor = "hx";
      git_protocol = "ssh";
    };
  };

  home.packages = with pkgs; [
    tree
    curl
    fastfetch
    jetbrains-mono
    file
    git-crypt
    ripgrep
    bat
    killall
    nixfmt
    nix-prefetch-github
    fd
    # tree-sitter
    fastmod
    hexyl
    # cachix
    # docker-compose
    asciinema
    cloc
    eza
    gnupg
    direnv
    podman
    qemu
    watch
    git-absorb
    pay-respects
  ];

  programs.ssh = {
    enable = machine != "work";
  } // configs.ssh;

  programs.git = {
    package = pkgs.git;
    enable = true;
  } // configs.git;

  xdg.configFile."helix/config.toml".source = (dirs.defaults + /helix/config.toml);
  xdg.configFile."helix/themes/grv.toml".source = (dirs.colorschemes + /helix/grv.toml);
  xdg.configFile."tree-sitter/config.json".text = builtins.toJSON (
    lib.importJSON (dirs.defaults + /tree-sitter/config.json)
    // {
      parser-directories = [ "${config.home.homeDirectory}/src/trees" ];
    }
  );
  xdg.configFile."kitty/dark-theme.auto.conf".source = (dirs.colorschemes + /kitty/grv.conf);
  # Commented out and created manually while I figure out a light theme.
  # xdg.configFile."kitty/light-theme.auto.conf".source = (dirs.colorschemes + /kitty/grv_light.conf);
  xdg.configFile."kitty/no-preference-theme.auto.conf".source = (dirs.colorschemes + /kitty/grv.conf);

  programs.kitty = {
    enable = true;
  } // configs.kitty;

  programs.fzf = {
    enable = true;
  } // configs.fzf;

  programs.lazygit = {
    enable = true;
  } // configs.lazygit;

  programs.zoxide = {
    enable = true;
    enableFishIntegration = true;
  };

  programs.mise = {
    enable = true;
    enableFishIntegration = true;
  };
}
