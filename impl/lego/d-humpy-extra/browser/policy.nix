{inputs, config, ...}: let
  dp = inputs.values.secret;
in {
  programs.firefox.policies = {
    Authentication = {
      SPNEGO = [".${dp.workstation.host}" ".microsoftazuread-sso.com"];
      Delegated = ["*.${dp.workstation.host}"];
    };
  };
  programs.chromium = {
    enable = true;
    extraOpts = {
      AuthServerAllowlist = "*.${dp.workstation.host}";
    };
  };
  security.krb5 = {
    enable = true;
    settings.libdefaults = {
      default_realm = dp.workstation.realm;
      dns_lookup_realm = false;
      ticket_lifetime = "24h";
      renew_lifetime = "7d";
      forwardable = true;
      rdns = false;
      default_ccache_name = "DIR:${config.revive.specifications.user.seal}/Data/krb5/%{uid}";
    };
  };
}
