{ pkgs, inputs, ... }:

{
  home-manager.users.rei = {
    imports = [
    inputs.noctalia.homeModules.default
    ];

    programs.noctalia-shell = {
      enable = true;
    };
  };


}
