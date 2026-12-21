
  ################
  ##### HOME #####
  ################

{
  inputs,
  lib,
  config,
  pkgs,
  ...
}: {

  home = {
    username = "tardigrade";
    homeDirectory = "/home/tardigrade";
  };

  #### MODULES
  imports = [
    # inputs.self.homeManagerModules.example ## MODULES FROM YOU
    # inputs.nix-colors.homeManagerModules.default ## MODULES FROM OTHER FLAKES
    # ./nvim.nix ## 
  ];

  #### OVERLAYS
  nixpkgs = {
    overlays = [
      #inputs.self.overlays.additions
      #inputs.self.overlays.modifications
      #inputs.self.overlays.unstable-packages
    ];
    ### NIXPKGS CONFIG
    config = {
      allowUnfree = true; ## ALLOW UNFREE PACKAGES
      nixpkgs.config.allowBroken = true; ## ALLOW BROKEN PACKAGES
    };
  };

  #### PACKAGES
  home.packages = with pkgs; [
    ### LEVEL 0
    git # <------------------- ## SOURCE CONTROL / ACCESS
    aria2 # <----------------- ## DOWNLOADER
    neovim # <---------------- ## TEXT EDITOR (CMD)
    ### LEVEL 1
    temurin-bin-25 # <-------- ## JAVA
    ghostty # <--------------- ## TERMINAL EMULATOR
    ranger # <---------------- ## FILES (CMD)
    nautilus # <-------------- ## FILES (APP)
    gedit # <----------------- ## TEXT EDITOR (APP)
    vlc # <------------------- ## MEDIA PLAYER
    qimgv # <----------------- ## PHOTO VIEWER
    kdePackages.okular # <---- ## DOCUMENT VIEWER
    librewolf # <------------- ## WEB BROWSER
    gnome-tweaks # <---------- ## GNOME ADVANCED
    gnome-multi-writer # <---- ## USB ISO WRITER
    distrobox # <------------- ## VIRTUALIZATION
    gparted # <--------------- ## PARTITION MANAGER (APP)
    ### LEVEL 2
    github-desktop # <-------- ## GITHUB GUI
    trilium-desktop # <------- ## KNOWLEDGE BASE (NOTES)
    thunderbird # <----------- ## EMAIL, CALENDAR, AND MESSAGING
    vesktop # <--------------- ## DISCORD CLIENT
    libreoffice # <----------- ## OFFICE SUITE
    gimp # <------------------ ## PHOTO EDITOR
    kdePackages.kdenlive # <-- ## VIDEO EDITOR
    kiwix # <----------------- ## WEB CONTENT VIEWER
    ### LEVEL 3
    prismlauncher # <--------- ## MINECRAFT LAUNCHER
    cheese # <---------------- ## WEBCAM RECORDER
    jellyfin-mpv-shim # <----- ## JELLYFIN (+)
    ### AUDIO
    pipewire.jack # <--------- ## PIPEWARE + JACK
    qjackctl # <-------------- ## JACK GUI
    easyeffects # <----------- ## SYSTEM-WIDE EQUALIZER
    lsp-plugins # <----------- ## PLUGIN SUITE
    strawberry # <------------ ## MUSIC PLAYER
    audacity # <-------------- ## AUDIO EDITOR
    ardour # <---------------- ## DAW
    musescore # <------------- ## MUSIC SCORING
    cardinal # <-------------- ## MODULAR SYNTH
    hydrogen # <-------------- ## DRUM MACHINE
  ];
  
  ### FONTS
  fonts.packages = with pkgs; [
    noto-fonts
    montserrat
    times-newer-roman
    cantarell-fonts
    roboto
    inter
  ];
  
  #### CONFIGURATION
  security.rtkit.enable = true; ## REAL TIME AUDIO
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
    jack.enable = true;
  };
  
  services.displayManager.gdm.enable = true; ## ENABLE GNOME DISPLAY
  services.desktopManager.gnome.enable = true; ## ENABLE GNOME DESKTOP
  services.gnome.core-apps.enable = false; ## DISABLE DEFAULT APPS
  services.gnome.games.enable = false; ## DISABLE DEFAULT GAMES
  services.gnome.core-developer-tools.enable = false; # DISABLE DEVELOPER TOOLS

  environment.variables.EDITOR = "neovim"; ## DEFAULT TEXT EDITOR = NEOVIM
  
  ### AUDIO PLUGIN PATHES
  environment.pathsToLink = [ "/lib/lv2" "/lib/ladspa" "/lib/vst" "/lib/vst3" ];
  environment.variables = {
    LV2_PATH = "/run/current-system/sw/lib/lv2:$HOME/.lv2";
    LADSPA_PATH = "/run/current-system/sw/lib/ladspa:$HOME/.ladspa";
    VST_PATH = "/run/current-system/sw/lib/vst:$HOME/.vst";
    VST3_PATH = "/run/current-system/sw/lib/vst3:$HOME/.vst3";
  };
  
  ### PRINTING
  services.printing.enable = true; ## ENABLE PRINTING
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  programs.home-manager.enable = true; ## ENABLE HOME-MANAGER
  home.stateVersion = "26.11"; ## https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
}
