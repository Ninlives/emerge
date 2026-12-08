{inputs, ...}: {
  imports = [ inputs.windows.nixosModules.windows-modern ];
  services.desktopManager.plasma6.enable = true;
  services.displayManager.plasma-login-manager.enable = true;
  windowsModern = {
    enable = true;
    flavor = "dark";
    accent = "auto";
    transparency.enable = true;
    roundedCorners.enable = true;
  };
}
