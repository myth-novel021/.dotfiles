{ lib, host, conf, inputs, ... }:


let
  mkUserConf = username:
    let
      name = username;
    in
    {
      users.users.${name} = {
        inherit (conf.name) isNormalUser extraGroups;
      };

      home-manager.users.${name} = { pkgs, lib, host, conf, inputs, name, ... }@args:
        import ../../home/home.nix; 
    };
        
in {
  imports = map mkUserConf host.users;

  users.mutableUsers = true;
  security.sudo = {
    enable = true;
    wheelNeedsPassword = true;
  };
  
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = { inherit host conf inputs; };
  };
}

