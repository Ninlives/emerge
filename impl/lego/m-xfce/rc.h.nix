{config, pkgs, lib, inputs, ...}: {
  wayland.windowManager.labwc = {
    enable = true;
    systemd.enable = false;
    autostart = [
      "unset QT_IM_MODULE"
      "unset GTK_IM_MODULE"
      "ibus start"
      "${lib.getExe pkgs.swaybg} -i ${inputs.data.content.resources "wallpapers/nixos-gruvbox-dark-blue.webp"}"
    ];
  };
  xdg.configFile."xfce4/labwc".source = config.lib.file.mkOutOfStoreSymlink "${config.xdg.configHome}/labwc";
}
