{inputs, ...}: {
  imports = [
    inputs.umbriel.homeModules.default
  ];

  programs.umbriel = {
    enable = true;

    settings = {
      layout = {
        mode = "dwindle";
        gap = 8;
      };

      keybinds = {
        # ============================================================
        # SYSTEM & LAUNCHERS
        # ============================================================

        # Hotkey cheatsheet
        "Mod+Shift+Slash" = {
          action = "cheatsheet-open";
          repeat = false;
        };

        # Applications
        "Mod+Return" = {
          action = "spawn kitty";
          repeat = false;
        };

        "Mod+D" = {
          action = "spawn noctalia msg panel-toggle launcher";
          repeat = false;
        };

        "Mod" = {
          action = "spawn noctalia msg panel-toggle launcher";
          repeat = false;
        };

        "Mod+Shift+B" = {
          action = "spawn firefox";
          repeat = false;
        };

        "Mod+Shift+E" = {
          action = "spawn dolphin";
          repeat = false;
        };

        # Noctalia panels
        "Mod+S" = {
          action = "spawn noctalia msg panel-toggle control-center";
          repeat = false;
        };

        "Mod+Period" = {
          action = "spawn noctalia msg settings-toggle";
          repeat = false;
        };

        "Mod+A" = {
          action = "spawn noctalia msg panel-toggle control-center audio";
          repeat = false;
        };

        "Mod+W" = {
          action = "spawn noctalia msg panel-toggle control-center network";
          repeat = false;
        };

        "Mod+B" = {
          action = "spawn noctalia msg panel-toggle control-center bluetooth";
          repeat = false;
        };

        "Mod+V" = {
          action = "spawn noctalia msg panel-toggle clipboard";
          repeat = false;
        };

        # ============================================================
        # MEDIA & BRIGHTNESS
        # ============================================================

        "XF86AudioRaiseVolume" = {
          action = "spawn noctalia msg volume-up";
          allow_when_locked = true;
        };

        "XF86AudioLowerVolume" = {
          action = "spawn noctalia msg volume-down";
          allow_when_locked = true;
        };

        "XF86AudioMute" = {
          action = "spawn noctalia msg volume-mute";
          allow_when_locked = true;
          repeat = false;
        };

        "XF86AudioMicMute" = {
          action = "spawn wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";
          allow_when_locked = true;
          repeat = false;
        };

        "XF86AudioPlay" = {
          action = "spawn noctalia msg media toggle";
          allow_when_locked = true;
          repeat = false;
        };

        "XF86AudioStop" = {
          action = "spawn playerctl stop";
          allow_when_locked = true;
          repeat = false;
        };

        "XF86AudioPrev" = {
          action = "spawn noctalia msg media previous";
          allow_when_locked = true;
        };

        "XF86AudioNext" = {
          action = "spawn noctalia msg media next";
          allow_when_locked = true;
        };

        "XF86MonBrightnessUp" = {
          action = "spawn noctalia msg brightness-up";
          allow_when_locked = true;
        };

        "XF86MonBrightnessDown" = {
          action = "spawn noctalia msg brightness-down";
          allow_when_locked = true;
        };

        # ============================================================
        # WINDOWS MANAGEMENT
        # ============================================================

        # Overview
        "Mod+Shift+A" = {
          action = "overview-toggle";
          repeat = false;
        };

        # Close window
        "Mod+Q" = {
          action = "window-close";
          repeat = false;
        };

        # ------------------------------------------------------------
        # Focus windows
        # ------------------------------------------------------------

        "Mod+Left" = "window-focus-left";
        "Mod+Down" = "window-focus-down";
        "Mod+Up" = "window-focus-up";
        "Mod+Right" = "window-focus-right";

        "Mod+H" = "window-focus-left";
        "Mod+J" = "window-focus-down";
        "Mod+K" = "window-focus-up";
        "Mod+L" = "window-focus-right";

        # ------------------------------------------------------------
        # Move columns / windows
        # ------------------------------------------------------------

        "Mod+Ctrl+Left" = "column-move-left";
        "Mod+Ctrl+Down" = "window-move-down";
        "Mod+Ctrl+Up" = "window-move-up";
        "Mod+Ctrl+Right" = "column-move-right";

        "Mod+Ctrl+H" = "column-move-left";
        "Mod+Ctrl+J" = "window-move-down";
        "Mod+Ctrl+K" = "window-move-up";
        "Mod+Ctrl+L" = "column-move-right";

        # ------------------------------------------------------------
        # Column first / last
        # ------------------------------------------------------------

        "Mod+Home" = "column-focus-first";
        "Mod+End" = "column-focus-last";

        "Mod+Ctrl+Home" = "column-move-to-first";
        "Mod+Ctrl+End" = "column-move-to-last";

        # ------------------------------------------------------------
        # Multi-monitor focus
        # ------------------------------------------------------------

        "Mod+Shift+Left" = "output-focus-left";
        "Mod+Shift+Down" = "output-focus-down";
        "Mod+Shift+Up" = "output-focus-up";
        "Mod+Shift+Right" = "output-focus-right";

        "Mod+Shift+H" = "output-focus-left";
        "Mod+Shift+J" = "output-focus-down";
        "Mod+Shift+K" = "output-focus-up";
        "Mod+Shift+L" = "output-focus-right";

        # ------------------------------------------------------------
        # Move columns to another monitor
        # ------------------------------------------------------------

        "Mod+Shift+Ctrl+Left" = "column-move-to-output-left";
        "Mod+Shift+Ctrl+Down" = "column-move-to-output-down";
        "Mod+Shift+Ctrl+Up" = "column-move-to-output-up";
        "Mod+Shift+Ctrl+Right" = "column-move-to-output-right";

        "Mod+Shift+Ctrl+H" = "column-move-to-output-left";
        "Mod+Shift+Ctrl+J" = "column-move-to-output-down";
        "Mod+Shift+Ctrl+K" = "column-move-to-output-up";
        "Mod+Shift+Ctrl+L" = "column-move-to-output-right";

        # ============================================================
        # WORKSPACES
        # ============================================================

        # Workspace navigation
        "Mod+Page_Down" = "workspace-next";
        "Mod+Page_Up" = "workspace-previous";

        "Mod+U" = "workspace-next";
        "Mod+I" = "workspace-previous";

        # Move column to another workspace
        "Mod+Ctrl+Page_Down" = "column-move-to-workspace-next";
        "Mod+Ctrl+Page_Up" = "column-move-to-workspace-previous";

        "Mod+Ctrl+U" = "column-move-to-workspace-next";
        "Mod+Ctrl+I" = "column-move-to-workspace-previous";

        # Move workspace itself
        "Mod+Shift+Page_Down" = "workspace-move-down";
        "Mod+Shift+Page_Up" = "workspace-move-up";

        "Mod+Shift+U" = "workspace-move-down";
        "Mod+Shift+I" = "workspace-move-up";

        # ------------------------------------------------------------
        # Workspaces 1-9
        # ------------------------------------------------------------

        "Mod+1" = "workspace-switch 1";
        "Mod+2" = "workspace-switch 2";
        "Mod+3" = "workspace-switch 3";
        "Mod+4" = "workspace-switch 4";
        "Mod+5" = "workspace-switch 5";
        "Mod+6" = "workspace-switch 6";
        "Mod+7" = "workspace-switch 7";
        "Mod+8" = "workspace-switch 8";
        "Mod+9" = "workspace-switch 9";

        # Move current column to workspace
        "Mod+Ctrl+1" = "column-move-to-workspace 1";
        "Mod+Ctrl+2" = "column-move-to-workspace 2";
        "Mod+Ctrl+3" = "column-move-to-workspace 3";
        "Mod+Ctrl+4" = "column-move-to-workspace 4";
        "Mod+Ctrl+5" = "column-move-to-workspace 5";
        "Mod+Ctrl+6" = "column-move-to-workspace 6";
        "Mod+Ctrl+7" = "column-move-to-workspace 7";
        "Mod+Ctrl+8" = "column-move-to-workspace 8";
        "Mod+Ctrl+9" = "column-move-to-workspace 9";

        # ============================================================
        # MOUSE WHEEL BINDS
        # ============================================================

        # Workspace navigation
        "Mod+WheelDown" = "workspace-next";
        "Mod+WheelUp" = "workspace-previous";

        # Move column between workspaces
        "Mod+Ctrl+WheelDown" = "column-move-to-workspace-next";
        "Mod+Ctrl+WheelUp" = "column-move-to-workspace-previous";

        # Horizontal focus
        "Mod+WheelRight" = "window-focus-right";
        "Mod+WheelLeft" = "window-focus-left";

        # Horizontal column movement
        "Mod+Ctrl+WheelRight" = "column-move-right";
        "Mod+Ctrl+WheelLeft" = "column-move-left";

        # Vertical wheel: horizontal focus
        "Mod+Shift+WheelDown" = "window-focus-right";
        "Mod+Shift+WheelUp" = "window-focus-left";

        # Vertical wheel: horizontal movement
        "Mod+Ctrl+Shift+WheelDown" = "column-move-right";
        "Mod+Ctrl+Shift+WheelUp" = "column-move-left";

        # ============================================================
        # LAYOUT OPERATIONS
        # ============================================================

        # Consume / Expel
        "Mod+BracketLeft" = "window-consume-or-expel-left";
        "Mod+BracketRight" = "window-consume-or-expel-right";

        # ------------------------------------------------------------
        # Resize presets
        # ------------------------------------------------------------

        # Column width presets
        "Mod+R" = "window-cycle-primary-extent";
        "Mod+Shift+R" = "window-cycle-primary-extent-back";

        # Window height presets
        "Mod+Ctrl+Shift+R" = "window-cycle-secondary-extent";

        # ------------------------------------------------------------
        # Fullscreen / Maximize
        # ------------------------------------------------------------

        "Mod+F" = {
          action = "window-toggle-maximize";
          repeat = false;
        };

        "Mod+Shift+F" = {
          action = "window-toggle-fullscreen";
          repeat = false;
        };

        "Mod+M" = {
          action = "window-toggle-maximize-to-edges";
          repeat = false;
        };

        # Expand column to available width
        "Mod+Ctrl+F" = "window-set-primary-extent 1.0";

        # ------------------------------------------------------------
        # Center
        # ------------------------------------------------------------

        "Mod+C" = "column-center";

        # ------------------------------------------------------------
        # Resize manually
        # ------------------------------------------------------------

        # Column width
        "Mod+Minus" = "window-modify-primary-extent -0.05";
        "Mod+Equal" = "window-modify-primary-extent +0.05";

        # Window height
        "Mod+Shift+Minus" = "window-modify-secondary-extent -0.05";
        "Mod+Shift+Equal" = "window-modify-secondary-extent +0.05";

        # ------------------------------------------------------------
        # Floating
        # ------------------------------------------------------------

        "Mod+O" = {
          action = "window-toggle-floating";
          repeat = false;
        };

        "Mod+Shift+V" = "window-focus-switch-floating";

        # ============================================================
        # SCREENSHOTS
        # ============================================================

        "Print" = {
          action = "spawn noctalia msg screenshot-region";
          repeat = false;
        };

        "Ctrl+Print" = {
          action = "spawn noctalia msg screenshot-fullscreen pick";
          repeat = false;
        };

        "Alt+Print" = {
          action = "spawn noctalia msg screenshot-window";
          repeat = false;
        };

        "Ctrl+Alt+Print" = {
          action = "spawn noctalia msg screenshot-region --annotate";
          repeat = false;
        };

        # ============================================================
        # SYSTEM & POWER
        # ============================================================

        # Keyboard shortcuts inhibition
        "Mod+Escape" = {
          action = "shortcuts-inhibit-toggle";
          allow_when_inhibited = true;
          repeat = false;
        };

        # Quit Umbriel session (confirmation required)
        "Ctrl+Alt+Delete" = {
          action = "session-quit";
          repeat = false;
        };

        # Power off all monitors
        "Mod+Shift+P" = {
          action = "dpms-off";
          repeat = false;
        };
      };
    };
  };
}
