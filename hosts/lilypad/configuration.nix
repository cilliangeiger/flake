
  #########################
  ##### APPLE SILICON #####
  #########################

{ config, lib, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      <apple-silicon-support/apple-silicon-support>
    ];

  hardware.asahi.enable = true; ## ENABLE APPLE SILICON SUPPORT
  hardware.asahi.setupAsahiSound = true; ## IMPORTANT AUDIO COMPONENTS
  
  boot.loader.systemd-boot.enable = true; # ENABLE SYSTEMD BOOT
  boot.loader.efi.canTouchEfiVariables = false; # DISABLE EFI TOUCH
  boot.kernelParams = [ "quiet" "appledrm.show_notch=1" ]; # QUIET BOOT, SHOW NOTCH

  nix.settings.experimental-features = [ "nix-command" "flakes" ]; # ENABLE FLAKES, COMMANDS

  time.timeZone = "America/Chicago"; ## TIMEZONE
  i18n.defaultLocale = "en_US.UTF-8"; ## LOCALE
  
  networking.hostName = "lilypad"; ## HOSTNAME
  networking.networkmanager.enable = true; ## ENABLE NETWORKING
  networking.networkmanager.wifi.backend = "wpa_supplicant"; ## WIFI DRIVER = WPA
  
  security.rtkit.enable = true; ## REAL TIME AUDIO

  environment.systemPackages = with pkgs; [ wget git ]; ## REQUIRED PACKAGES

  ### USER
  users.users."tardigrade" = {
    isNormalUser = true;
    description = "Water Bear";
    extraGroups = [ "wheel" ]; # Enable ‘sudo’ for the user.
  };
  
  ### PRINTING
  services.printing.enable = true; ## ENABLE PRINTING
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  system.stateVersion = "26.11"; ## https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
}
