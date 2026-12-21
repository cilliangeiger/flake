
  ######################
  ##### AMD X86_64 #####
  ######################

let
  pkgs = import <nixpkgs> {};
  nix-flatpak = pkgs.fetchFromGitHub {
    owner = "gmodena";
    repo = "nix-flatpak";
    rev = "v0.6.0";
    hash = "sha256-iAVVHi7X3kWORftY+LVbRiStRnQEob2TULWyjMS6dWg=";
  };
in

{ config, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      "${nix-flatpak}/modules/nixos.nix"
    ];
  
  #### FUNDAMENTALS
  boot.kernelPackages = pkgs.linuxPackages_latest; ## KERNEL BRANCH (STABLE)
  boot.loader.systemd-boot.enable = true; ## ENABLE SYSTEMD BOOT
  boot.loader.efi.canTouchEfiVariables = true; ## ENABLE EFI TOUCH
  
  nix.settings.experimental-features = [ "nix-command" "flakes" ]; ## ENABLE FLAKES, COMMANDS

  time.timeZone = "America/Chicago"; ## TIMEZONE
  i18n.defaultLocale = "en_US.UTF-8"; ## LOCALE
  
  networking.hostName = "lagoon"; ## HOSTNAME
  networking.networkmanager.enable = true; ## ENABLE NETWORKING
  networking.networkmanager.wifi.backend = "wpa_supplicant"; ## WIFI DRIVER = WPA

  security.rtkit.enable = true; ## REAL TIME AUDIO

  environment.systemPackages = with pkgs; [ wget git ]; ## REQUIRED PACKAGES

  ### USER
  users.users."tartigrade" = {
    isNormalUser = true;
    description = "Water Bear";
    extraGroups = [ "wheel" ];
    packages = with pkgs; [
      steam # <------------ ## STEAM...
      steam-unwrapped # <-- ## (CONT.)
    ];
  };
  
  ### PRINTING
  services.printing.enable = true; ## ENABLE PRINTING
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };
  
  ### FLATPAK
  services.flatpak = {
    enable = true;
    packages = [
      "org.vinegarhq.Sober"
    ];
  };

  system.stateVersion = "26.11"; ## https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
}
