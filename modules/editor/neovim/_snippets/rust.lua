local ls = require('luasnip')
local s = ls.snippet
local i = ls.insert_node
local fmta = require('luasnip.extras.fmt').fmta

return {
  s({ trig = "struct", desc = "Basic struct implementation" },
    fmta([[
      #[derive(Debug)]
      struct <> {
          <>
      }
    ]],
    {
      i(1, 'name'),
      i(0)
    })
  ),

  s({ trig = "error", desc = "Error boilerplate"},
    fmta([[
      #[derive(Debug)]
      pub enum Error {
          <>
      }

      // Error boilerplate

      impl core::fmt::Display for Error {
          fn fmt(&self, fmt: &mut core::fmt::Formatter) ->> core::result::Result<<(), core::fmt::Error>> {
              write!(fmt, "{self:?}")
          }
      }

      impl std::error::Error for Error {}
    ]], { i(0) })
  ),
}
