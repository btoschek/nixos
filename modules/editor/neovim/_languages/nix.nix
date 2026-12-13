{
  lib,
  pkgs,
  ...
}: {
  plugins.conform-nvim.settings = {
    formatters_by_ft = {
      nix = ["alejandra"];
    };

    # Install formatter globally if nix language selected
    formatters.alejandra = {
      command = lib.getExe pkgs.alejandra;
    };
  };
}
