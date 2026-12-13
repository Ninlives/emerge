{inputs, ...}: {
  services.xserver.enable = true;
  services.xserver.displayManager.lightdm.enable = true;
  services.xserver.desktopManager.xfce.enable = true;
  services.xserver.desktopManager.xfce.enableWaylandSession = true;
  services.xserver.displayManager.lightdm.extraConfig = ''
    minimum-vt = 7
  '';

  imports = [inputs.win98ply.nixosModules.default];
}
