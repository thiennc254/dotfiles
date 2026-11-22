{
  pkgs,
  inputs,
  ...
}: {
  imports = [inputs.umbriel.nixosModules.default];

  programs = {
    niri = {
      enable = true;
      package = pkgs.niri;
    };
    umbriel.enable = true;
  };

  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gnome
      pkgs.xdg-desktop-portal-gtk
    ];
    config = {
      niri = {
        default = ["gnome" "gtk"];
      };
    };
  };

  environment.sessionVariables = {
    NIRI_DISABLE_SYSTEM_MANAGER_NOTIFY = "1";
  };

  systemd.user.services.niri.enableDefaultPath = false;
}
