{ ... }:

{
  programs.noctalia = {
    enable = true;

    settings = {
      bar.default = {
        position = "bottom";
        auto_hide = false;
        margin_ends = 0; # pleine largeur
        margin_edge = 0; # collée au bord
        radius = 0; # coins carrés
        background_opacity = 0.4;
        capsule_opacity = 0.4;

        start = [
          # "launcher"
          # "wallpaper"
          "cpu"
          "ram"
          "temperature"
          "spacer"
          "taskbar"
          "spacer"
        ];
        center = [
          "workspaces"
          # "noctalia/notes:notes"
        ];
        # end = [
        #   "media"
        #   "tray"
        #   "notifications"
        #   "clipboard"
        #   "network"
        #   "bluetooth"
        #   "volume"
        #   "brightness"
        #   "battery"
        #   # "control-center"
        #   "session"
        # ];

        end = [
          "audio-vis"
          "weather"
          "media"
          "tray"
          "network"
          "bluetooth"
          "volume"
          "brightness"
          "power_profile"
          "battery"
          # "control-center"
          "wallhaven"
          # "noctalia/mpvpaper:mpvpaper"
          # "flatpak-bg"
          "clipboard"
          "notifications"
          "clock"
          "session"
        ];

      };

      control_center.calendar = {
        show_events_card = false;
        show_week_numbers = true; # ISO 8601 week numbers in the month grid
        show_events_location = true; # show each event's location below its time
        hide_past_events = false; # hide today's finished events from the event list
        past_events_threshold_minutes = 30;
      };

      audio = {
        enable_sounds = true;
        enable_volume_sounds = false;
      };

      brightness = {
        enable_ddcutil = true;
      };

      idle.behavior = {
        lock = {
          timeout = 600;
          action = "lock";
          enabled = true;
        };
        screen-off = {
          timeout = 300;
          action = "screen_off";
          enabled = false;
        };
      };

      widget = {
        cpu = {
          type = "sysmon";
          stat = "cpu_usage";
          visualization = "gauge";
          show_value = true;
          label_min_width = 27;
        };

        ram = {
          type = "sysmon";
          stat = "ram_used";
          visualization = "gauge";
          show_value = true;
          label_min_width = 45;
        };

        temperature = {
          type = "sysmon";
          stat = "cpu_temp";
          visualization = "none";
          show_value = true;
          label_min_width = 30;
        };

        audio-vis = {
          type = "audio_visualizer";
          width = 104;
          # width = 64;
          bands = 20;
          centered = true;
          show_when_idle = false;
          color_1 = "primary";
          color_2 = "secondary";
        };

        media = {
          hide_when_no_media = true;
          hide_when_idle = false;
          max_length = 220;
          title_scroll = "on_hover";
        };

        wallhaven = {
          type = "noctalia/wallhaven:wallhaven";
          glyph = "photo";
          color = "secondary";
        };

        flatpak-bg = {
          type = "naijnus/flatpak-bg:bar";
          always_show = false; # n'apparaît que s'il y a des apps en arrière-plan
          show_count = true;
        };

        volume = {
          actions = {
            scroll_up = "volume-up 2%";
            scroll_down = "volume-down 2%";
          };
        };
      };

      plugins = {
        enabled = [
          "noctalia/screen_recorder"
          "noctalia/wallhaven"
          # "noctalia/notes"
          "noctalia/mpvpaper"
          "naijnus/flatpak-bg"
          "styrish/modernclock"
          "avivbintangaringga/nix-monitor"
          "rylos/usb-manager"
          "shadowshard4080/storage-manager"
        ];
        auto_update = "all"; # "all" | "official" | "none"; background git updates on startup and every 6 hours

        source = [
          {
            name = "official";
            kind = "git";
            location = "https://github.com/noctalia-dev/official-plugins";
            enabled = true;
          }
          {
            name = "community";
            kind = "git";
            location = "https://github.com/noctalia-dev/community-plugins";
            enabled = true;
          }

          # # Source "my-dev" (Chemin local)
          # {
          #   name = "my-dev";
          #   kind = "path";
          #   location = "~/dev/my-plugins"; # Ou un chemin absolu comme "/home/votre-user/dev/my-plugins"
          #   enabled = true;
          # }
        ];
      };

      plugin_settings."noctalia/wallhaven" = {
        download_dir = "/home/user/.wallpapers/wallhaven";
      };

      plugin_settings."noctalia/mpvpaper" = {
        video_directory = "/home/user/Videos/wallpapers";
        mute = true;
        hardware_decode = true;
        glyph = "movie";
        mpv_options = "hwdec=vaapi";
      };

      plugin_settings."naijnus/flatpak-bg" = {
        interval = 5;
        stop_timeout = 5;
        ignored_apps = [ ]; # ids Flatpak à ne jamais lister, ex. "com.example.App"
      };

      plugin_settings."avivbintangaringga/nix-monitor" = {
        branch = "nixos-26.05";
      };

      plugin_settings."rylos/usb-manager" = {
        auto_mount = false;
        file_manager = "nautilus";
      };

      plugin_settings."shadowshard4080/storage-manager" = {
        low_space_warning = true;
      };

      # plugin_settings."noctalia/notes" = {
      #   notes_dir = "/home/user/Documents/Notes";
      #   extension = "md,txt,org";
      #   glyph = "notes";
      # };

      theme = {
        mode = "dark";
        source = "wallpaper";
        wallpaper_scheme = "m3-content";

        templates = {
          # onglet "Intégré"
          enable_builtin_templates = true;
          builtin_ids = [
            "niri"
            "gtk3"
            "gtk4"
            "qt"
            "foot"
            "btop"
            "alacritty"
          ];

          # onglet "Communauté"
          enable_community_templates = true;
          community_ids = [
            "opencode"
            "tmux"
          ];
        };

      };

      wallpaper = {
        directory = "/home/user/.wallpapers";
        automation = {
          enabled = false;
          interval_seconds = 1800;
          order = "random";
          pause_on_fullscreen = false;
          recursive = true;
        };
      };

      nightlight = {
        enabled = false;
        force = false;

        temperature_day = 6500;
        temperature_night = 4000;
      };

      weather = {
        enabled = true;
        refresh_minutes = 30;
        unit = "metric";
        effects = true;
      };

      location = {
        auto_locate = false;
        address = "Lausanne";
        # latitude = "46,5185";
        # longitude = "6,6385";
      };

      system.monitor = {
        enabled = true; # sample CPU, memory, network, load, temperature, GPU VRAM, and disk statistics
        cpu_temp_sensor_path = ""; # exact temp*_input path for CPU temperature override; empty = auto
        cpu_poll_seconds = 2.0; # CPU usage, frequency, temperature, and load average
        gpu_poll_seconds = 5.0; # GPU temperature, usage, and VRAM; probes run only while displayed
        memory_poll_seconds = 2.0; # RAM usage
        network_poll_seconds = 3.0; # network throughput
        disk_poll_seconds = 10.0; # disk usage and swap usage
      };

      shell = {
        password_style = "random";
        session = {
          grid = false;
          grid_columns = 3;
          actions = [
            {
              action = "lock";
              enabled = true;
              shortcut = "v";
            }
            {
              action = "suspend";
              enabled = true;
              shortcut = "s";
            }
            {
              action = "logout";
              enabled = true;
              shortcut = "d";
            }
            {
              action = "reboot";
              enabled = true;
              shortcut = "r";
            }
            {
              action = "shutdown";
              enabled = true;
              shortcut = "e";
            }
          ];
        };
      };

    };
  };
}
