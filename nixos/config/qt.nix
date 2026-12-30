{pkgs, ...}:
{
  qt = {
    enable = true;
    # style = "kvantum";
    # platformTheme = "qt5ct";
  };
  environment.systemPackages =  with pkgs; [
    kdePackages.qt6ct
    kdePackages.qtstyleplugin-kvantum
    libsForQt5.qt5ct
    libsForQt5.qtstyleplugin-kvantum
  ];
}
