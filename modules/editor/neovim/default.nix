{
  inputs,
  den,
  ...
}: {
  den.aspects.base.homeManager = {pkgs, ...}: {
    imports = [
      inputs.nixvim.homeModules.nixvim
    ];

    home.sessionVariables = {
      EDITOR = "nvim";
    };

    programs.nixvim = {
      enable = true;

      imports = [
        ./_keymaps.nix
        ./_options.nix
        ./_plugins

        ./_languages/nix.nix
        ./_languages/rust.nix
      ];

      colorschemes.everforest.enable = true;

      colorschemes.tokyonight = {
        #enable = true;
        settings = {
          style = "night";
        };
      };
    };
  };
}
