{ config, lib, pkgs, inputs, ... }:

{
  imports = [ ./features/auth.nix ];

  time.timeZone = "America/Denver";

  i18n.defaultLocale = "en_US.UTF-8";

  networking = {
    firewall.checkReversePath = false;
    networkmanager.plugins = with pkgs; [
      networkmanager-openvpn
    ];
  };

  users.users.marten = {
    isNormalUser = true;
    shell = pkgs.zsh;
    extraGroups = [
      "dialout"
      "docker"
      "input"
      "networkmanager"
      "uinput"
      "wheel"
    ];
  };

  virtualisation.docker = {
    enable = true;
    storageDriver = "btrfs";
  };

  programs.zsh.enable = true;

  programs.ssh = {
    startAgent = true;
    extraConfig = ''
      Host github.com
        Hostname ssh.github.com
        Port 443
        User git
    '';
  };

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
    publish.userServices = true;
  };

  services.printing = {
    enable = true;
    drivers = with pkgs; [
      cups-filters
      cups-browsed
    ];
  };

  services.upower.enable = true;

  services.power-profiles-daemon.enable = true;

  environment.systemPackages =
    (with pkgs; [
      bat
      delta
      dig
      eza
      ffmpeg
      fzf
      gcc
      gh
      git
      git-lfs
      htop
      lazygit
      neovim
      nodejs_22
      opencode
      openssl
      parted
      proton-vpn-cli
      pv
      ripgrep
      starship
      tmux
      tree-sitter
      unp
      usbutils
      vim
      wget
      yubikey-manager
    ]);

  programs.localsend = {
    enable = true;
    openFirewall = true;
  };

  # fix neovim lsp in dev shell
  programs.nix-ld.enable = true;

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
  };

  nix.optimise = {
    automatic = true;
    dates = [ "weekly" ];
  };
}
