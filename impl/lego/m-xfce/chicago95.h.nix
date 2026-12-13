{pkgs, config, lib, ...}:
let
  chicago95 = pkgs.stdenvNoCC.mkDerivation {
    pname = "Chicago95";
    version = "2026.10.01";
  
    src = pkgs.fetchFromGitHub {
      owner = "grassmunk";
      repo = "Chicago95";
      rev = "5da19b8b1e2a886ebf6628403023d5fac3acc3ee";
      hash = "sha256-8d9wrgoUwKvlEUJXF8E8tP0iNJlkWjbO4E5X0ZViZ8Y=";
    };

    buildPhase = ''
      sed -i -e 's/window.label.text.justify.*/window.label.text.justify: center/' \
        Theme/Chicago95/openbox-3/themerc
    '';

    installPhase = ''
      mkdir -p $out/share/{themes,icons}
      cp -r Theme/Chicago95 $out/share/themes/
      cp -r Icons/* $out/share/icons/
      cp -r Cursors/* $out/share/icons/
    '';

    dontFixup = true;
  };
in {
  home.packages = [chicago95 pkgs.xfce4-whiskermenu-plugin];
  gtk = {
    enable = true;
    theme.name = "Chicago95";
    iconTheme.name = "Chicago95";
    cursorTheme.name = "Chicago95";
    gtk4.theme = config.gtk.theme;
  };

  wayland.windowManager.labwc = {
    environment = [ "XCURSOR_THEME=Chicago95_Animated_Hourglass_Cursors" ];
    rc = {
      theme = {
        name = "Chicago95";
        cornerRadius = 0;
        font = {
          "@name" = "sans";
          "@weight" = "bold";
          "@size" = "12";
        };
      };
    };
  };

  xfconf = {
    enable = true;
    settings = {
      xfce4-desktop = {
        "desktop-icons/file-icons/show-network-removable" = false;
      };
      xsettings = {
        "Net/ThemeName" = "Chicago95";
        "Net/IconThemeName" = "Chicago95";
        "Gtk/CursorThemeName" = "Chicago95";
        "Gtk/FontName" = "Sans 12";
      };
      xfwm4 = {
        "general/theme" = "Chicago95";
        "general/title_font" = "Sans Bold 8";
        "general/title_alignment" = "left";
      };
      xfce4-notifyd = {
        "theme" = "Chicago95";
        "initial-opacity" = 1.0;
      };
      xfce4-panel = let
        mkPlugin = name: attr: index:
          [{name = "plugins/plugin-${toString index}"; value = name;}]
          ++ lib.mapAttrsToList (k: v: { name = "plugins/plugin-${toString index}/${k}"; value = v; }) attr;
        mkPlugin' = name: index: mkPlugin name {} index;
        mkPlugins = plugins: with lib; listToAttrs (flatten (imap1 (i: p: p i) plugins));
        mkPanelPlugins = index: plugins: with lib;
          { "panels/panel-${toString index}/plugin-ids" = genList (i: i + 1) (length plugins); }
          // (mkPlugins plugins);
        separator = style: mkPlugin "separator" { expand = false; inherit style; };
        padding = mkPlugin "separator" { expand = true; style = 0; };
      in {
        "panels" = [0];
        "panels/panel-0/autohide-behavior" = 0;
        "panels/panel-0/background-style" = 0;
        "panels/panel-0/disable-struts" = false;
        "panels/panel-0/icon-size" = 16;
        "panels/panel-0/length" = 100.0;
        "panels/panel-0/length-adjust" = true;
        "panels/panel-0/mode" = 0;
        "panels/panel-0/position" = "p=8;x=0;y=0";
        "panels/panel-0/position-locked" = true;
        "panels/panel-0/size" = 32;
        "panels/panel-0/span-monitors" = false;
      } // (mkPanelPlugins 0 [
        (mkPlugin "whiskermenu" {
          show-button-title = true;
          button-title = "Start";
        })
        (separator 2)
        (mkPlugin' "showdesktop")
        (mkPlugin "tasklist" {
          flat-buttons = false;
          include-all-monitors = true;
          show-handle = false;
          sort-order = 4;
          window-scrolling = false;
        })
        padding
        (separator 1)
        (mkPlugin' "notification-plugin")
        (mkPlugin "systray" {
          icon-size = 16;
          show-frame = true;
          size-max = 19;
          # square-icons = true;
          single-row = true;

        })
        (mkPlugin "pulseaudio" {
          enable-keyboard-shortcuts = true;
          enable-mpris = true;
          show-notifications = true;
        })
        (mkPlugin "clock" {
          digital-format = "%I:%M %p";
        })
      ]);
    };
  };
}
