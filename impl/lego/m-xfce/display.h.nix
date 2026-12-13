{
  lib,
  config,
  pkgs,
  nixosConfig,
  ...
}: let
  display-src = "${nixosConfig.revive.specifications.user.seal}/Programs/misc/displays.xml";
  display-dst = "${config.xdg.configHome}/xfce4/xfconf/xfce-perchannel-xml/displays.xml";
  cat = "${pkgs.coreutils}/bin/cat";
  mkdir = "${pkgs.coreutils}/bin/mkdir";
in {
  home.activation.setup-display = lib.hm.dag.entryAfter ["writeBoundary"] ''
    ${mkdir} -p ${dirOf display-src}
    if [[ -f "${display-src}" ]];then
      ${mkdir} -p ${dirOf display-dst}
      ${cat} ${display-src} > ${display-dst}
    fi
  '';
  job.cleanup = ''
    if [[ -f "${display-dst}" ]];then
      ${cat} ${display-dst} > ${display-src}
    fi
  '';
}
