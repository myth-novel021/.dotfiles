{ pkgs, config, host, conf, name, ... }:

let
{
  imports = map( package: ./components/${package}.nix ) conf.${name}.package;

  home.username = name;
  home.homeDirectory = "/home/${name}";

  home.stateVersion = host.stateVersion;

  programs.home-manager.enable = true;

  xdg.enable = true;

  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
    BROWSER = "brave";
    TERMINAL = "ghostty";
  };
}
