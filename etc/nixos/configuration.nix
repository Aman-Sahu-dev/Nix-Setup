
{ config, lib, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  # Nix Flakes & Store Settings
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    auto-optimise-store = true;
    trusted-users = [ "root" "@wheel" ];
  };

  # Bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 5;
  boot.loader.efi.canTouchEfiVariables = true;

  # Networking & Timezone
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
  time.timeZone = "Asia/Kolkata";

  # Enable touchpad and mouse support via libinput
  services.libinput.enable = true;

  # Power & UPower services
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;

  # Display Manager (greetd + tuigreet)
  services.greetd = {
    enable = true;
    useTextGreeter = true;
    settings = {
      default_session = {
        command = "${lib.getExe pkgs.tuigreet} --time --remember --asterisks --cmd niri-session";
        user = "greeter";
      };
    };
  };

  # User Account
  users.users.immortal = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "video" "input" ];
    initialPassword = "changeme";
    shell = pkgs.fish;
  };

  # Virtualization & Security
  virtualisation.docker.enable = true;
  security.polkit.enable = true;

  # Window Manager & Shell Programs
  programs.niri.enable = true;
  systemd.user.services.niri.enableDefaultPath = false;

  programs.fish.enable = true;
  programs.starship.enable = true;

  # System Packages
  environment.systemPackages = with pkgs; [
    noctalia

    # Core CLI & System Utilities
    git
    curl
    wget
    btop
    ripgrep
    fd
    lazygit

    # Languages, Compilers & Build Tools
    go
    rustup
    gcc
    gnumake

    # Neovim & LazyVim LSPs / Formatters
    neovim
    tree-sitter
    lua-language-server
    stylua
    shfmt

    # Terminal & Desktop Apps
    foot
    firefox
    docker
    eza

    # Wayland / Niri Desktop Utilities & Theming
    wl-clipboard
    cliphist
    cava
    matugen
    adw-gtk3
  ];

  # Fonts
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  system.stateVersion = "27.05";
}
