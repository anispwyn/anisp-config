{
  inputs,
  pkgs,
  src,
  ...
}: {
  imports = [inputs.sonora.homeModules.default];

  programs.sonora = {
    enable = true;
    package = inputs.sonora.packages.${pkgs.stdenv.hostPlatform.system}.sonora;
    settings = {
      provider = "youtube";
      normalisation = false;
      gapless = true;
      sponsorblock = true;
      keep_tracks = true;
      cache_gb = 2;
      offline_mode = false;
      equalizer = false;
      equalizer_profiles = [
        {
          name = "";
          preamp = "auto";
          filters = [
            {
              kind = "peak";
              frequency = 31.25;
              gain = 0.0;
              q = 1.4142135623730951;
              enabled = true;
            }
            {
              kind = "peak";
              frequency = 62.5;
              gain = 0.0;
              q = 1.4142135623730951;
              enabled = true;
            }
            {
              kind = "peak";
              frequency = 125.0;
              gain = 0.0;
              q = 1.4142135623730951;
              enabled = true;
            }
            {
              kind = "peak";
              frequency = 250.0;
              gain = 0.0;
              q = 1.4142135623730951;
              enabled = true;
            }
            {
              kind = "peak";
              frequency = 500.0;
              gain = 0.0;
              q = 1.4142135623730951;
              enabled = true;
            }
            {
              kind = "peak";
              frequency = 1000.0;
              gain = 0.0;
              q = 1.4142135623730951;
              enabled = true;
            }
            {
              kind = "peak";
              frequency = 2000.0;
              gain = 0.0;
              q = 1.4142135623730951;
              enabled = true;
            }
            {
              kind = "peak";
              frequency = 4000.0;
              gain = 0.0;
              q = 1.4142135623730951;
              enabled = true;
            }
            {
              kind = "peak";
              frequency = 8000.0;
              gain = 0.0;
              q = 1.4142135623730951;
              enabled = true;
            }
            {
              kind = "peak";
              frequency = 16000.0;
              gain = 0.0;
              q = 1.4142135623730951;
              enabled = true;
            }
          ];
        }
      ];
      equalizer_profile = 0;
      equalizer_rules = [];
      equalizer_advanced = false;
      equalizer_bass = 0.0;
      equalizer_treble = 0.0;
      spotify_connect = true;
      spotify_connect_name = "both";
      spotify_connect_custom_name = "";
      sessions_button = true;
      sessions_official = true;
      sessions_server = "";
      discord_presence = true;
      discord_name = "title";
      discord_show_paused = true;
      discord_badge = "off";
      discord_without_details = false;
      discord_show_album = true;
      discord_hide_on_connect = false;
      discord_sonora_button = true;
      discord_provider_button = true;
      artwork_for_local_files = true;
      discord_upload_covers = true;
      discord_cover_official = true;
      discord_cover_server = "";
      lyrics_for_local_files = false;
      output_device = null;
      output_rate = 44100;
      output_buffer = 1024;
      output_match_rate = false;
      subsonic_format = null;
      subsonic_bitrate = null;
      stream_quality = "high";
      local_lyrics_offered = false;
      subsonic_lyrics_offered = true;
      jellyfin_lyrics_offered = true;
      lyrics_enabled = true;
      plex_lyrics_offered = true;
      lyrics_providers = ["Apple Music" "Kugou" "LrcLib" "Musixmatch" "NetEase" "Spotify" "YouTube Music" "Subsonic" "Jellyfin" "Plex"];
      lyrics_provider_priority = ["Kugou" "NetEase" "LrcLib" "Apple Music" "Musixmatch" "Spotify" "YouTube Music" "Local" "Subsonic"];
      lyrics_prefer_word_synced = true;
      karaoke_lyrics = true;
      blur_lyrics = true;
      scroll_plain_lyrics = true;
      romanized_lyrics = true;
      panel_lyrics_scale = 1.0;
      fullscreen_lyrics_scale = 0.79999995;
      romanization_scripts = {
        japanese = true;
        chinese = true;
        korean = true;
        cyrillic = false;
        greek = false;
        arabic = false;
        other = false;
      };
      adaptive_menu = true;
      check_updates = false;
      auto_update = true;
      update_channel = "";
      close_to_tray = true;
      tray_icon = true;
      launch_at_login = false;
      stay_awake = true;
      now_playing_on_file_open = true;
      taskbar_progress = true;
      language = "auto";
      font = "auto";
      startup = "home";
      scrobble_percent = 50;
      scrobble_four_minutes = true;
      appearance = {
        theme = "system";
        adaptive_theme = true;
        ambient = false;
        ambient_motion = false;
        visualizer = true;
        visualizer_style = "wave";
        visualizer_absolute = false;
        visualizer_screens = {
          cover = true;
          lyrics = false;
          queue = false;
        };
        player_bar_layout = "compact";
        player_bar_island = "off";
        player_bar_island_page = true;
        player_bar_transparent = true;
        player_bar_time_left = false;
        icons = "lucide";
        rounding = "subtle";
        row_size = "compact";
        page_width = "centered";
        blur = true;
        blur_window = true;
        font_size = 12.0;
        transparent = false;
        transparency = 0.0;
        server_side_decorations = true;
        window_rounding = "square";
        window_controls = true;
        traffic_light_controls = false;
        traffic_light_reversed = false;
        controls_on_left = false;
        reduce_motion = "system";
        motion_pace = "base";
        battery_saver = "off";
        theme_overrides = {
          background = null;
          foreground = null;
          border = null;
          muted = null;
          overlay = null;
          overlay_foreground = null;
          muted_foreground = null;
          secondary = null;
          secondary_hover = null;
          secondary_active = null;
          primary = null;
          primary_foreground = null;
          primary_hover = null;
          danger = null;
          danger_foreground = null;
          danger_hover = null;
          popover = null;
          popover_foreground = null;
          progress_bar = null;
          selection = null;
          sidebar = null;
          sidebar_accent = null;
          sidebar_border = null;
          title_bar_border = null;
          table_head = null;
          table_head_foreground = null;
          table_row_border = null;
          table_hover = null;
          table_active = null;
          table_active_border = null;
          status_error = null;
          status_success = null;
          status_warning = null;
          status_info = null;
          radius = null;
          font_size = null;
        };
        fullscreen_controls_autohide = "automatic";
        os_fullscreen = false;
      };
    };
  };

  xdg.configFile."sonora/themes/transparent.json".source = src + "/modules/hm/gui/sonora/transparent.json";
}
