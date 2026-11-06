{ inputs, pkgs, ... }:
{
  imports = [
    ./dms.nix
    #./greetd.nix
  ];
  programs.uwsm.enable = true;
  # programs.regreet.enable = true;
  programs.hyprland = {
    withUWSM = true;
    enable = true;
  # set the flake package
  # package = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.hyprland;
    # # make sure to also set the portal package, so that they are in sync
    # portalPackage = inputs.hyprland.packages.${pkgs.stdenv.hostPlatform.system}.xdg-desktop-portal-hyprland;
    # systemd.enable = true;
  };
  nix.settings = {
    substituters = ["https://hyprland.cachix.org"];
    trusted-substituters = ["https://hyprland.cachix.org"];
    trusted-public-keys = ["hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="];
  };

  environment.sessionVariables = {
    # Tell XWayland apps (like Steam) not to scale themselves
    "NIXOS_OZONE_WL" = "1";
    # for grimblast, otherwise it saves in ~/Pictures
    "XDG_SCREENSHOTS_DIR" = "$HOME/Pictures/Screenshots";
  };

  services.blueman.enable = true;

  environment.systemPackages = with pkgs; [
    grimblast
    wl-clipboard
    #lsp
    hyprls
    hyprlock
    hyprshot

    #launcher
    hyprlauncher
    hyprsunset
    hyprpolkitagent
    hyprsysteminfo
    # hyprshutdown
    pipewire
    # terminal
    # swaynotificationcenter
    libnotify
    # screensharing
    pipewire
    wireplumber
    # bar
    qt5.qtwayland
    qt6.qtwayland


    # qt themeing
    inputs.hyprqt6engine.packages.${pkgs.stdenv.hostPlatform.system}.default
    ### Waybar stuff
    waybar
    wttrbar
    waybar-mpris

    # helps with steam games recognixing my monitor
    xrandr
  ];
  xdg.icons.enable = true;
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
    config.common.default = ["hyprland"];
  };
}
