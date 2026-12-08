{
  inputs,
  ...
}: {
  dconf.settings = {
    "system/proxy".mode = "auto";
    "org/gnome/desktop/background".picture-uri = "file://${inputs.data.content.resources "wallpapers/jez.jpg"}";
    "org/gnome/desktop/background".picture-uri-dark = "file://${inputs.data.content.resources "wallpapers/jez.jpg"}";
    "org/gnome/shell".favorite-apps = ["teams-pwa.desktop"];
  };
}
