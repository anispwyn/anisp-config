{
  config,
  inputs,
  lib,
  pkgs,
  src,
  ...
}: let
  cfg = config.my.desktop;
  isPlasma = cfg.enable && cfg.preset == "kde";
in {
  config = lib.mkIf isPlasma {
    programs.plasma = {
      configFile = {
        baloofilerc.General.dbVersion = 2;
        dolphinrc.General.ViewPropsTimestamp = "2026,3,9,1,16,4.945";
        dolphinrc."KFileDialog Settings"."Places Icons Auto-resize" = false;
        dolphinrc."KFileDialog Settings"."Places Icons Static Size" = 22;
        kactivitymanagerdrc.activities."67d3acf3-61e1-4208-a332-e10038e110e8" = "Default";
        kcminputrc.Keyboard.RepeatDelay = 200;
        kcminputrc.Keyboard.RepeatRate = 100;
        kcminputrc.Mouse.X11LibInputXAccelProfileFlat = true;
        kcminputrc.Mouse.cursorTheme = "Breeze_Light";
        kded5rc.Module-device_automounter.autoload = false;
        kdeglobals.General.UseSystemBell = true;
        kdeglobals.KDE.contrast = 7;
        kdeglobals.KDE.frameContrast = 0.2;
        kdeglobals."KFileDialog Settings"."Allow Expansion" = false;
        kdeglobals."KFileDialog Settings"."Automatically select filename extension" = true;
        kdeglobals."KFileDialog Settings"."Breadcrumb Navigation" = false;
        kdeglobals."KFileDialog Settings"."Decoration position" = 2;
        kdeglobals."KFileDialog Settings"."Show Full Path" = false;
        kdeglobals."KFileDialog Settings"."Show Inline Previews" = true;
        kdeglobals."KFileDialog Settings"."Show Preview" = false;
        kdeglobals."KFileDialog Settings"."Show Speedbar" = true;
        kdeglobals."KFileDialog Settings"."Show hidden files" = false;
        kdeglobals."KFileDialog Settings"."Sort by" = "Name";
        kdeglobals."KFileDialog Settings"."Sort directories first" = true;
        kdeglobals."KFileDialog Settings"."Sort hidden files last" = false;
        kdeglobals."KFileDialog Settings"."Sort reversed" = false;
        kdeglobals."KFileDialog Settings"."Speedbar Width" = 183;
        kdeglobals."KFileDialog Settings"."View Style" = "DetailTree";
        kdeglobals.KScreen.ScreenScaleFactors = "eDP-1=1;";
        kdeglobals.WM.activeBackground = "25,23,36";
        kdeglobals.WM.activeBlend = "235,188,186";
        kdeglobals.WM.activeForeground = "224,222,244";
        kdeglobals.WM.inactiveBackground = "25,23,36";
        kdeglobals.WM.inactiveBlend = "110,106,134";
        kdeglobals.WM.inactiveForeground = "224,222,244";
        kiorc.Confirmations.ConfirmDelete = true;
        krunnerrc.General.FreeFloating = true;
        krunnerrc.Plugins.browserhistoryEnabled = false;
        krunnerrc.Plugins.browsertabsEnabled = false;
        krunnerrc.Plugins.helprunnerEnabled = false;
        krunnerrc.Plugins.krunner_appstreamEnabled = false;
        krunnerrc.Plugins.krunner_bookmarksrunnerEnabled = false;
        krunnerrc.Plugins.krunner_charrunnerEnabled = false;
        krunnerrc.Plugins.krunner_katesessionsEnabled = false;
        krunnerrc.Plugins.krunner_keysEnabled = false;
        krunnerrc.Plugins.krunner_killEnabled = false;
        krunnerrc.Plugins.krunner_konsoleprofilesEnabled = false;
        krunnerrc.Plugins.krunner_placesrunnerEnabled = false;
        krunnerrc.Plugins.krunner_recentdocumentsEnabled = false;
        krunnerrc.Plugins.krunner_spellcheckEnabled = false;
        krunnerrc.Plugins.krunner_webshortcutsEnabled = false;
        krunnerrc.Plugins."org.kde.activities2Enabled" = false;
        krunnerrc.Plugins.windowsEnabled = false;
        krunnerrc."Plugins/Favorites".plugins = "krunner_sessions,krunner_powerdevil,krunner_services,krunner_systemsettings";
        kscreenlockerrc.Daemon.Timeout = 3;
        kuriikwsfilterrc.General.EnableWebShortcuts = true;
        kuriikwsfilterrc.General.KeywordDelimiter = ":";
        kuriikwsfilterrc.General.PreferredWebShortcuts = "";
        kuriikwsfilterrc.General.UsePreferredWebShortcutsOnly = false;
        kwalletrc.Wallet."Close When Idle" = false;
        kwalletrc.Wallet."Close on Screensaver" = false;
        kwalletrc.Wallet."Default Wallet" = "kdewallet";
        kwalletrc.Wallet.Enabled = false;
        kwalletrc.Wallet."First Use" = false;
        kwalletrc.Wallet."Idle Timeout" = 10;
        kwalletrc.Wallet."Launch Manager" = false;
        kwalletrc.Wallet."Leave Manager Open" = false;
        kwalletrc.Wallet."Leave Open" = true;
        kwalletrc.Wallet."Prompt on Open" = false;
        kwalletrc.Wallet."Use One Wallet" = true;
        kwalletrc."org.freedesktop.secrets".apiEnabled = false;
        kwinrc.Desktops.Id_1 = "4e1b67a3-7f39-4390-846e-aacd0ce5211f";
        kwinrc.Desktops.Id_2 = "15b01019-7daf-41cf-9eec-4e9379fbcaf0";
        kwinrc.Desktops.Id_3 = "006c9cf1-e22d-435e-910e-a78095705fea";
        kwinrc.Desktops.Id_4 = "9007b3ec-0a89-425c-b561-7e2ecced4afe";
        kwinrc.Desktops.Id_5 = "1780e6e4-0725-4a0e-8f18-415549586ac8";
        kwinrc.Desktops.Id_6 = "e415c5e6-eb35-4d92-892c-f85151f9a02d";
        kwinrc.Desktops.Id_7 = "ca4ef1ce-7204-4ced-8b97-f36eaeaa4df9";
        kwinrc.Desktops.Id_8 = "9426d540-c2f3-43b3-867f-d87ea731691c";
        kwinrc.Desktops.Id_9 = "4c20bb94-1fcc-4ec6-ba7d-433562a22652";
        kwinrc.Desktops.Number = 9;
        kwinrc.Desktops.Rows = 1;
        kwinrc.Plugins.glideEnabled = true;
        kwinrc.Plugins.hidecursorEnabled = true;
        kwinrc.Plugins.poloniumEnabled = true;
        kwinrc.Plugins.scaleEnabled = false;
        kwinrc.Plugins.shakecursorEnabled = false;
        kwinrc.Plugins.translucencyEnabled = true;
        kwinrc.Script-polonium.DefaultEngine = 1;
        kwinrc.Script-polonium.HalfKeepMaster = true;
        kwinrc.Script-polonium.InsertionPoint = 1;
        kwinrc.Script-polonium.MaximizeSingle = true;
        kwinrc.Script-polonium.PillarsPillarCount = 2;
        kwinrc.Wayland.EnablePrimarySelection = false;
        kwinrc.Windows.AutoRaise = true;
        kwinrc.Windows.AutoRaiseInterval = 0;
        kwinrc.Windows.DelayFocusInterval = 0;
        kwinrc.Windows.FocusPolicy = "FocusFollowsMouse";
        kwinrc.Windows.Placement = "Centered";
        kwinrc.Xwayland.Scale = 1;
        kwinrulesrc."2f5d5206-30b0-4790-99bd-7dcc46bca4c8".Description = "no ssd";
        kwinrulesrc."2f5d5206-30b0-4790-99bd-7dcc46bca4c8".noborder = true;
        kwinrulesrc."2f5d5206-30b0-4790-99bd-7dcc46bca4c8".noborderrule = 2;
        kwinrulesrc."66c0d237-172c-41c0-9de6-e8efe3a3c58b".Description = "disable server side decor";
        kwinrulesrc."66c0d237-172c-41c0-9de6-e8efe3a3c58b".noborder = true;
        kwinrulesrc."66c0d237-172c-41c0-9de6-e8efe3a3c58b".noborderrule = 2;
        kwinrulesrc.General.count = 1;
        kwinrulesrc.General.rules = "66c0d237-172c-41c0-9de6-e8efe3a3c58b";
        kxkbrc.Layout.DisplayNames = ",";
        kxkbrc.Layout.LayoutList = "us,th";
        kxkbrc.Layout.Use = true;
        kxkbrc.Layout.VariantList = ",";
        plasma-localerc.Formats.LANG = "en_US.UTF-8";
        plasmanotifyrc.Notifications.PopupPosition = "TopRight";
        plasmarc.Wallpapers.usersWallpapers = "${src}/hosts/hm/anisp/wallpapers/HLoAT6paUAA2nXU.jpg";
        spectaclerc.General.clipboardGroup = "PostScreenshotCopyImage";
        spectaclerc.ImageSave.translatedScreenshotsFolder = "Screenshots";
        spectaclerc.VideoSave.translatedScreencastsFolder = "Screencasts";
        spectaclerc.ViewerWindow."1920x1080 screen: Height" = 1072;
        spectaclerc.ViewerWindow."1920x1080 screen: Width" = 1912;
      };
    };
  };
}
