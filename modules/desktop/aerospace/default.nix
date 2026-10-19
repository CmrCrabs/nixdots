
{
 lib,
 config,
 pkgs,
 ...
}:
let
  gaps = 30;
in {
  options.aerospace.enable = lib.mkEnableOption "enables aerospace";

  config = lib.mkIf config.aerospace.enable {
    programs.aerospace = {
      enable = true;
      launchd.enable = true;
      settings = {
        start-at-login = true;

        exec-on-workspace-change = [
            "/bin/bash"
            "-c"
            "~/icarus/scripts/window_change.sh"
        ];

        mode.main.binding = {
          alt-h = "focus left";
          alt-l = "focus right";
          alt-k = "focus up";
          alt-j = "focus down";
          alt-tab = "focus dfs-next --boundaries-action wrap-around-the-workspace";
          alt-shift-tab = "focus dfs-prev --boundaries-action wrap-around-the-workspace";
          shift-alt-h = "move left";
          shift-alt-l = "move right";
          shift-alt-k = "move up";
          shift-alt-j = "move down";


          alt-1 = "workspace 1";
          alt-2 = "workspace 2";
          alt-3 = "workspace 3";
          alt-4 = "workspace 4";
          alt-5 = "workspace 5";
          alt-6 = "workspace 6";
          alt-7 = "workspace 7";
          alt-8 = "workspace 8";
          alt-9 = "workspace 9";
          alt-shift-1 = "move-node-to-workspace 1";
          alt-shift-2 = "move-node-to-workspace 2";
          alt-shift-3 = "move-node-to-workspace 3";
          alt-shift-4 = "move-node-to-workspace 4";
          alt-shift-5 = "move-node-to-workspace 5";
          alt-shift-6 = "move-node-to-workspace 6";
          alt-shift-7 = "move-node-to-workspace 7";
          alt-shift-8 = "move-node-to-workspace 8";
          alt-shift-9 = "move-node-to-workspace 9";

          alt-f = "layout floating tiling";
          alt-a = "layout tiles accordion";
          alt-b = "layout horizontal vertical";
          alt-m = "macos-native-fullscreen";
          # alt-e = "exec-and-forget ${pkgs.emacs-31}/bin/emacs";

          alt-shift-s = "exec-and-forget screencapture -i -c";
        };

        gaps = {
          inner.horizontal = gaps;
          inner.vertical = gaps;
          outer.left = gaps;
          outer.top = gaps;
          outer.bottom = gaps;
          outer.right = gaps;
        };
        on-window-detected = [
          {
            "if".app-id = "org.gnu.Emacs";
            run = "move-node-to-workspace 1";
          }
          {
            "if".app-id = "org.mozilla.firefox";
            run = "move-node-to-workspace 3";
          }
          {
            "if".app-id = "org.kicad-pcb";
            run = "move-node-to-workspace 2";
          }
          {
            "if".app-id = "md.obsidian";
            run = "move-node-to-workspace 3";
          }
          {
            "if".app-id = "com.hnc.Discord";
            run = "move-node-to-workspace 5";
          }
          {
            "if".app-id = "com.spotify.client";
            run = "move-node-to-workspace 4";
          }
          {
            "if".app-id = "com.codeweavers.CrossOver";
            run = "move-node-to-workspace 6";
          }
          {
            "if".app-id = "com.valve.steam";
            run = "move-node-to-workspace 6";
          }
        ];
      };
    };
  };
}
