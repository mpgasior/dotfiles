return {
  cmd = { "lua-language-server" },
  filetypes = { "lua" },
  root_markers = { '.git', 'init.lua' },
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      diagnostics = {
        globals = {},
      },
      workspace = {
        library = {
          vim.env.VIMRUNTIME,
          vim.fn.stdpath('config'),
        },
        checkThirdParty = false,
      },
    }
  }
}
