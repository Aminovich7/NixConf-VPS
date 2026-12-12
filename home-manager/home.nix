{config, pkgs, ...}:{
    imports = [
        ./modules/default.nix
    ];

    home.username = "cxy";
    home.homeDirectory = "/home/cxy";
    home.stateVersion = "26.05";













}
