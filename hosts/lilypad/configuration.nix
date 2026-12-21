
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
  nixpkgs.config.allowUnfree = true; ## ALLOW UNFREE PACKAGES
  nixpkgs.config.allowBroken = true; ## ALLOW BROKEN PACKAGES

  time.timeZone = "America/Chicago"; ## TIMEZONE
  i18n.defaultLocale = "en_US.UTF-8"; ## LOCALE
  
  networking.hostName = "lilypad"; ## HOSTNAME
  networking.networkmanager.enable = true; ## ENABLE NETWORKING
  networking.networkmanager.wifi.backend = "wpa_supplicant"; ## WIFI DRIVER = WPA
  
  ### ENABLE PIPEWIRE W/ ALSA, PULSE, JACK
  security.rtkit.enable = true; ## REAL TIME AUDIO
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
    jack.enable = true;
  };

  environment.systemPackages = with pkgs; [ wget git ]; ## REQUIRED PACKAGES

  services.displayManager.gdm.enable = true; ## ENABLE GNOME DISPLAY
  services.desktopManager.gnome.enable = true; ## ENABLE GNOME DESKTOP
  services.gnome.core-apps.enable = false; ## DISABLE DEFAULT APPS
  services.gnome.games.enable = false; ## DISABLE DEFAULT GAMES
  services.gnome.core-developer-tools.enable = false; # DISABLE DEVELOPER TOOLS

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
