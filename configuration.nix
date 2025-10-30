{ config, pkgs, ... }:

{
  system.stateVersion = "25.05"; # eller den version du installerer
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  users.users.tonni = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "audio" "video" "bluetooth" ];
  };

  # Basis
  services.xserver.enable = false;
  services.greetd = {
    enable = true;
    settings.default_session = {
      command = "${pkgs.tuigreet}/bin/tuigreet --cmd niri";
      user = "tonni";
    };
  };

  # Netværk, lyd og bluetooth
  networking.networkmanager.enable = true;
  sound.enable = true;
  hardware.pulseaudio.enable = false;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
    jack.enable = true;
  };
  hardware.bluetooth.enable = true;

  # Systemværktøjer
  services.dbus.enable = true;
  services.udisks2.enable = true;
  programs.dconf.enable = true;

  # Systempakker
  environment.systemPackages = with pkgs; [
    git
    neovim
    alacritty
    brave
    vscode
    spotify
    bitwarden
    gimp
    inkscape
    waybar
    niri
    mako
    fuzzel
  ];

  # Wayland opsætning
  programs.niri.enable = true;
  programs.waybar.enable = true;

  # Sudo
  security.sudo.enable = true;
  security.sudo.wheelNeedsPassword = false;

  # Locale
  time.timeZone = "Europe/Copenhagen";
  i18n.defaultLocale = "da_DK.UTF-8";
  console.keyMap = "dk";
}
