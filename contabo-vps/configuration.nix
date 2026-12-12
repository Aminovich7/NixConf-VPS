{ pkgs, ... }: {
  imports = [
    ./hardware-configuration.nix
    ./networking.nix # generated at runtime by nixos-infect

  ];

  # Workaround for https://github.com/NixOS/nix/issues/8502
  services.logrotate.checkConfig = false;

  boot.tmp.cleanOnBoot = true;
  zramSwap.enable = true;
  networking.hostName = "nixos";
  networking.domain = "";
  networking.firewall.enable = true;

  nixpkgs.config.allowUnfree = true;

  programs.git.enable = true;

 programs.zsh.enable = true;
  users.defaultUserShell = pkgs.zsh;
  users.users.cxy = {
    isNormalUser = true;
    description = "CXY";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [

    ];
  };



  environment.systemPackages = with pkgs; [
   podman
   podman-compose
];




  services.openssh = {
   enable = true;
   settings.PasswordAuthentication = false;
   };

  services.nginx = {
    enable = true;
    virtualHosts = {
        "mikkimaus.uz" = {
            serverName = "mikkimaus.uz";
            useACMEHost = "mikkimaus.uz";
            acmeRoot = "/var/lib/acme/challenges-mikkimaus";
            addSSL = true;
            forceSSL = false;
            locations."/" = {
                return = "200 \"Why are you g*y?\"";
                extraConfig = ''
                   default_type text/html;
                '';
           };
        };
    };
};

  networking.firewall.allowedTCPPorts = [
    80
    443
];


  users.users.nginx.extraGroups = [ "acme" ];

  security.acme = {
    acceptTerms = true;
    defaults.email = "m.aminovich7@gmail.com";
    # Staging server for testing configurations....
    # defaults.server = "https://acme-staging-v02.api.letsencrypt.org/directory";
    certs = {
        "mikkimaus.uz" = {
            webroot = "/var/lib/acme/challenges-mikkimaus";
            email = "m.aminovich7@gmail.com";
            group = "nginx";
        };
     };
  };



  users.users.root.openssh.authorizedKeys.keys = [''ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDqcRHHs8YWJLZwhFJJF8YcsZq+R0ALRdrv7+w1gd3KJ m.aminovich7@gmail.com'' ];
  users.users.cxy.openssh.authorizedKeys.keys = [''ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDqcRHHs8YWJLZwhFJJF8YcsZq+R0ALRdrv7+w1gd3KJ m.aminovich7@gmail.com'' ];




  system.stateVersion = "26.11";

}
