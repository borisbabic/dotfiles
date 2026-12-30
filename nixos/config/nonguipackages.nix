{ inputs, pkgs, ... }:
let
  for_lazyvim = with pkgs; [
    lazygit
    delta
    gcc
    unzip
    luarocks
    python3
    tree-sitter
    lua-language-server
    shfmt
  ];
  # nodePkgs = with pkgs; [
  #   #nodePackages.bower
  #   nodePackages.grunt-cli
  # ];

  # pythonPkgs = with pkgs; [
  #   python3Packages.pip
  #   python3Packages.setuptools
  #   python3Packages.twine # for publishing/updating packages: twine upload dist/*
  #   python3Packages.pylint
  #   # python3Packages.autopep8
  # ];
  # luaPkgs = with pkgs.luaPackages; [
  #   lua
  #   luacheck
  # ];
  # gstreamerPlugins = with pkgs.gst_all_1; [
  #   gst-plugins-bad
  #   gst-plugins-base #removed?
  #   gst-plugins-good
  #   gst-plugins-ugly
  #
  # ];

in
{
  programs.yazi = {
    enable = true;
  };

  # programs.adb.enable = true;
  environment.systemPackages = with pkgs; [
    # concord-tui
    #inputs.concord-tui.packages.${pkgs.stdenv.hostPlatform.system}.default
    android-tools

    #beets
    bat # better cat
    cloc
    coreutils-prefixed
    uutils-coreutils-noprefix
    cpufrequtils
    # emacs
    devenv
    direnv
    eza # better ls
    exfat
    expect # provides unbuffer which allows you to do something like `unbuffer command | tee file` and preserve color

    fd # find alternative
    feh # image viewer
    #   _                      _            _     _       _          _   _     _
    #  | |_ _   _ _ __ _ __   | |_ _____  _| |_  (_)_ __ | |_ ___   | |_| |__ (_)___
    #  | __| | | | '__| '_ \  | __/ _ \ \/ / __| | | '_ \| __/ _ \  | __| '_ \| / __|
    #  | |_| |_| | |  | | | | | ||  __/>  <| |_  | | | | | || (_) | | |_| | | | \__ \
    #   \__|\__,_|_|  |_| |_|  \__\___/_/\_\\__| |_|_| |_|\__\___/   \__|_| |_|_|___/
    # figlet # see above
    file
    fzf #fuzzy search
    git
    hdparm
    # <system monitors>
    #glances # monitoring, shows more stuff than htop
    # provides dgop
    dux-gop
    btop
    htop
    # </system monitors>

    inotify-tools
    jq
    # aspell #spellcheck, usefull with emacs
    # aspellDicts.en
    lshw
    lsof
    lolcat # fabulously color output
    multitail
    ncdu # du cli browser
    nix-search-cli
    nmap
    # for graphics
    nvtopPackages.full
    # nox
    # p7zip abandoned
    parted
    # patchelf
    # pwgen # generate password
    ripgrep
    rsync
    shared-mime-info
    speedtest-cli
    sqlite
    sshfs-fuse
    stow
    # stress # stress test
    tmux
    traceroute
    upower
    usbutils #lsusb and co
    wget
    which
    zsh
    zoxide

    # file manage
    pgcli

    gnupg
    # postgresql
  ] ++ for_lazyvim;
  services.atd.enable = true;

  # lets devenv manage binary caches
  nix.settings.trusted-users = [ "root" "boris" ];

}
