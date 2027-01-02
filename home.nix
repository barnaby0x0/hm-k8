{
  pkgs-unstable,
  pkgs,
  lib,
  ...
}:
#let
#
#  azertyDigits = [
#    "ampersand"
#    "eacute"
#    "quotedbl"
#    "apostrophe"
#    "parenleft"
#    "Minus"
#    "egrave"
#    "underscore"
#    "ccedilla"
#  ];
#
#  workspaceBinds = lib.listToAttrs (
#    lib.concatLists (
#      lib.imap1 (i: key: [
#        {
#          name = "Mod+${key}";
#          value.focus-workspace = i;
#        }
#        {
#          name = "Mod+Ctrl+${key}";
#          value.move-column-to-workspace = i;
#        }
#      ]) azertyDigits
#    )
#  );
#in
{
  home.username = "user";
  home.homeDirectory = "/home/user";
  home.stateVersion = "26.05";

  imports = [
    ./user/flatpak.nix
    ./user/noctalia.nix
  ];

  my.user.git = {
    name = "Victor";
    email = "victor@mail.net";
  };

  programs = {
    keepassxc = {
      enable = true;
      autostart = false;
      settings = {
        FdoSecrets.Enabled = true;
        Browser.Enabled = false;
      };
    };
  };

  my.programs = {
    aichat.enable = true;
    brave.enable = true;
    codium.enable = true;
    firefox.enable = true;
    git.enable = true;
    skills.enable = true;
    terminator.enable = true;
    vim.enable = true;
    zsh.enable = true;
    opencode.enable = true;
    opencode.projects = {
      home-manager = {
        path = "Workspace/home-manager";
        port = 4097;
        cloud = false;
      };
      #nix-config = {
      #  path = "Workspace/nix-config";
      #  port = 4098;
      #  cloud = false;
      #};
      sandbox = {
        path = "Workspace/openbox/sandbox";
        port = 4099;
        cloud = true;
      };
    };
  };

  # Override binds
  # my.programs.niri.extraBinds = {
  #   "Mod+Shift+B".spawn = [ "brave" ];
  #   "Mod+Alt+T".spawn = [ "terminator" ];
  #   "Mod+Alt+C".spawn-sh = "noctalia msg panel-toggle rylos/usb-manager:panel";
  #   "Mod+A" = {
  #     _props = {
  #       repeat = false;
  #       hotkey-overlay-title = "Overview";
  #     };
  #     toggle-overview = { };
  #   };
  #   "Mod+Ctrl+S".spawn-sh = "noctalia msg panel-toggle shadowshard4080/storage-manager:manager";
  # };

  #my.programs.niri.extraBinds = workspaceBinds // {
  my.programs.niri.extraBinds = {

    "Mod+Shift+B".spawn = [ "brave" ];
    "Mod+Alt+T".spawn = [ "terminator" ];
    "Mod+Alt+C".spawn-sh = "noctalia msg panel-toggle rylos/usb-manager:panel";
    "Mod+A" = {
      _props = {
        repeat = false;
        hotkey-overlay-title = "Overview";
      };
      toggle-overview = { };
    };
    "Mod+Ctrl+S".spawn-sh = "noctalia msg panel-toggle shadowshard4080/storage-manager:manager";

    # AZERTY : [ ] en US = ^ $
    "Mod+dead_circumflex".consume-or-expel-window-left = { };
    "Mod+dollar".consume-or-expel-window-right = { };

    # AZERTY : , . / en US = ; : !
    "Mod+semicolon".consume-window-into-column = { };
    "Mod+colon".expel-window-from-column = { };
    "Mod+Shift+exclam".show-hotkey-overlay = { };

    # AZERTY : - en US = )   (Mod+Minus est repris par le workspace 6)
    "Mod+parenright".set-column-width = "-10%";
    "Mod+Shift+parenright".set-window-height = "-10%";
  };

  # Taille du curseur (méthode qui fonctionne)
  home.pointerCursor = {
    enable = true;
    name = "Adwaita";
    package = pkgs.adwaita-icon-theme;
    size = 24;
    gtk.enable = true;
    x11.enable = true;
  };

  # Et éventuellement
  # dconf.settings."org/gnome/desktop/interface" = {
  #   cursor-theme = "Adwaita";
  #   cursor-size = 24;
  # };

  home.packages = with pkgs; [
    home-manager
    nixfmt-tree
    pkgs-unstable.mpvpaper
    pkgs-unstable.mpv
    socat
    ripgrep
    virt-viewer
    btop
    htop
  ];
}
