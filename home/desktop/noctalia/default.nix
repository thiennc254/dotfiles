{inputs, ...}: {
  imports = [
    inputs.luciole.nixosModules.default

    ./umbriel.nix
    ./wayland-shell.nix
  ];

  programs.luciole.enable = true;
  services.gvfs.enable = true;
}
