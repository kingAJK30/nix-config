{ ... }: {
  home-manager.sharedModules = [
    {
      wayland.windowManager.sway.config = {
        output = {
          # Main: Dell S2725QS (4K). Logical size at 2x is 1920x1080.
          "DP-2" = {
            mode = "3840x2160@120.000Hz";
            scale = "2";
            pos = "0 0";
          };
          # Secondary: ASUS VG279QM (1080p), right of the Dell.
          "HDMI-A-2" = {
            mode = "1920x1080@239.760Hz";
            pos = "1920 0";
          };
        };

        workspaceOutputAssign = [
          { workspace = "1"; output = "DP-2"; }
          { workspace = "10"; output = "HDMI-A-2"; }
        ];

        # Sway has no "primary" output, so focus the main one at login.
        startup = [
          { command = "swaymsg focus output DP-2"; }
        ];
      };
    }
  ];
}
