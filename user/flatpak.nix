{ config, ... }:

{

  services.flatpak = {
    enable = true;

    update.auto = {
      enable = true;
      onCalendar = "weekly";
    };

    packages = [
      "io.github.kolunmi.Bazaar"
      "com.github.qarmin.czkawka"
      "com.github.tchx84.Flatseal"
      "com.obsproject.Studio"
      "fr.free.Homebank"
      "im.riot.Riot"
      "io.github.flattool.Warehouse"
      "io.mpv.Mpv"
      "md.obsidian.Obsidian"
      "net.sourceforge.mcomix"
      "org.electrum.electrum"
      "org.gnome.Calculator"
      "org.gnome.gitg"
      "org.gnome.meld"
      "org.kde.kleopatra"
      "org.kde.okular"
      "org.kde.yakuake"
      "org.keepassxc.KeePassXC"
      "org.sqlitebrowser.sqlitebrowser"
      "io.github.gnacho.Scribe"
      "io.github.totoshko88.RustConn"
    ];
  };

  xdg.systemDirs.data = [
    "${config.home.homeDirectory}/.local/share/flatpak/exports/share"
  ];
}
