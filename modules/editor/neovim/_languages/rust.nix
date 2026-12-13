{
  plugins.conform-nvim.settings = {
    formatters_by_ft.rust = ["rustfmt"];

    formatters.rustfmt = {
      options.default_edition = "2021";
    };
  };

  lsp.servers.rust_analyzer = {
    enable = true;
    settings = {
      # Run against all targets ("ssr" & "hydrate") for leptos projects
      cargo.features = "all";

      # Ignore server procmacro annotation (otherwise annotated functions are always greyed-out)
      procMacro.ignored.leptos_macro = "server";
    };
  };
}
