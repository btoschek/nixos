{
  config,
  lib,
  ...
}: {
  plugins.blink-cmp-git.enable = true;

  plugins.blink-cmp = {
    enable = true;

    setupLspCapabilities = true;
    autoLoad = true;

    settings = {
      keymap = {
        "<C-k>" = [
          "select_prev"
          "fallback"
        ];
        "<C-j>" = [
          "select_next"
          "fallback"
        ];
        "<C-d>" = [
          "scroll_documentation_down"
          "fallback"
        ];
        "<C-f>" = [
          "scroll_documentation_up"
          "fallback"
        ];
        "<C-Space>" = [
          "select_and_accept"
          "fallback"
        ];
      };

      snippets.preset = "luasnip";

      sources = {
        default = [
          "buffer"
          "snippets"
          "lsp"
          "path"
          "git"
        ];

        providers = {
          git = {
            name = "Git";
            module = "blink-cmp-git";
            enabled = config.plugins.blink-cmp-git.enable;
            score_offset = 100;
            should_show_items.__raw = ''
              function()
                return vim.o.filetype == 'gitcommit' or vim.o.filetype == 'markdown'
              end
            '';
            opts = {
              commit = {};
              git_centers = {github = {};};
            };
          };
        };
      };

      completion = {
        documentation = {
          auto_show = true;
          treesitter_highlighting = true;
          window = {
            winhighlight = "Normal:BlinkCmpDoc,FloatBorder:BlinkCmpDocBorder,EndOfBuffer:BlinkCmpDoc";
            # direction_priority.menu   # TODO: Check
          };
        };

        menu = {
          enabled = true;
          auto_show = true;
          border = "none";
          draw = {
            columns = [
              {
                __unkeyed-1 = "kind_icon";
              }
              {
                __unkeyed-1 = "label";
                #gap = 1;
              }
              {
                __unkeyed-1 = "kind";
              }
            ];
          };
        };

        ghost_text.enabled = true;
      };

      signature.enabled = true;

      appearance = {
        nerd_font_variant = "mono";
        kind_icons = {
          Text = "󰉿";
          Method = "";
          Function = "󰊕";
          Constructor = "󰒓";

          Field = "󰜢";
          Variable = "󰆦";
          Property = "󰖷";

          Class = "󱡠";
          Interface = "󱡠";
          Struct = "󱡠";
          Module = "󰅩";

          Unit = "󰪚";
          Value = "󰦨";
          Enum = "󰦨";
          EnumMember = "󰦨";

          Keyword = "󰻾";
          Constant = "󰏿";

          Snippet = "󱄽";
          Color = "󰏘";
          File = "󰈔";
          Reference = "󰬲";
          Folder = "󰉋";
          Event = "󱐋";
          Operator = "󰪚";
          TypeParameter = "󰬛";
          Error = "󰏭";
          Warning = "󰏯";
          Information = "󰏮";
          Hint = "󰏭";
        };
      };
    };
  };
}
