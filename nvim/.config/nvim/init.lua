vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.opt.clipboard = "unnamedplus"

vim.o.number = true
vim.o.undofile = true
vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.expandtab = true
vim.o.autoindent = true
vim.o.smartindent = true

vim.o.wrap = false
vim.o.textwidth = 0
vim.o.laststatus = 2
vim.o.showtabline = 2
vim.o.list = true
vim.o.scrolloff = 8

vim.o.splitright = true
vim.o.splitbelow = true

vim.o.updatetime = 300
vim.o.timeoutlen = 500
vim.o.ttimeoutlen = 0

vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.termguicolors = true
vim.o.cursorline = true

vim.diagnostic.config({
  virtual_text = true,
  virtual_lines = {
    current_line = true,
    overflow = 'wrap'
  },
})

vim.pack.add({
  { src = "https://github.com/nvim-lua/plenary.nvim" },
  { src = "https://github.com/ibhagwan/fzf-lua" },
  { src = "https://github.com/mikavilpas/yazi.nvim" },
  { src = "https://github.com/nvim-tree/nvim-web-devicons" },
  -- { src = "https://github.com/folke/tokyonight.nvim" },
  -- { src = "https://github.com/neanias/everforest-nvim" },
  { src = "https://github.com/nvim-tree/nvim-tree.lua" },
  { src = "https://github.com/folke/which-key.nvim" },
  { src = "https://github.com/mason-org/mason.nvim" },
  { src = "https://github.com/saghen/blink.lib" },
  { src = "https://github.com/saghen/blink.cmp" },
})

require('which-key').setup({})
require('fzf-lua').setup({})
vim.keymap.set("n", "<leader>ft", "<CMD> FzfLua<CR>", { desc = "FzfLua" })
vim.keymap.set("n", "<leader>g", "<CMD> FzfLua live_grep<CR>", { desc = "FzfLua live_grep" })
vim.keymap.set("n", "<leader>b", "<CMD> FzfLua lgrep_curbuf<CR>", { desc = "FzfLua lgrep_curbuf" })
vim.keymap.set("n", "<leader>d", "<CMD> FzfLua diagnostics_document<CR>", { desc = "FzfLua diagnostics_document" })
vim.keymap.set("n", "<leader>q", "<CMD> FzfLua quickfix<CR>", { desc = "FzfLua quickfix" })

require('yazi').setup({
  open_for_directories = true,
  keymaps = {
    change_working_directory = "<C-]>",
  },
  integrations = {
    grep_in_selected_files = "fzf-lua",
    grep_in_directory = "fzf-lua",
  },
})
vim.keymap.set("n", "<leader>-", "<CMD> Yazi<CR>", { desc = "Open yazi at current file" })
vim.keymap.set("n", "<leader>=", "<CMD> Yazi cwd<CR>", { desc = "Open yazi at current working dir" })

require('nvim-tree').setup({
  hijack_netrw = false,
  update_focused_file = { enable = true, },
  filters = { custom = { "^\\.git$" }, },
  view = { width = { min = "25%", max = "25%" } },
})

vim.keymap.set("n", "<leader>e", "<CMD> NvimTreeFocus<CR>", { desc = "Focus NvimTree" })
vim.keymap.set("n", "<leader>h", "<CMD> NvimTreeToggle<CR>", { desc = "Toggle NvimTree" })

local cmp = require('blink.cmp')
cmp.build():pwait()

cmp.setup({
  keymap = { preset = "default" },
  appearance = {
    nerd_font_variant = "mono",
  },
  completion = { documentation = { auto_show = true }, ghost_text = { enabled = true } },
  signature = { enabled = true, window = { show_documentation = true }, },
  sources = {
    default = { "lsp", "path", "snippets", "buffer" },
  },
  fuzzy = { implementation = "prefer_rust_with_warning" },
  cmdline = {
    keymap = { preset = "inherit" },
    completion = { menu = { auto_show = true } },
  },
})

vim.lsp.config('*', {
  capabilities = require('blink.cmp').get_lsp_capabilities(),
})

require('mason').setup({})

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(args)
    local bufnr = args.buf
    local client = vim.lsp.get_client_by_id(args.data.client_id)

    if not client then return end

    vim.keymap.set("n", "grd", vim.lsp.buf.definition, {
      buffer = bufnr,
      silent = true,
      desc = "LSP: Go to Definition"
    })
    vim.keymap.set("n", "grD", vim.lsp.buf.declaration, {
      buffer = bufnr,
      silent = true,
      desc = "LSP: Go to Declaration"
    })

    local format_group = vim.api.nvim_create_augroup("LspFormatting", { clear = false })
    if client and client:supports_method("textDocument/formatting") then
      vim.api.nvim_clear_autocmds({ group = format_group, buffer = bufnr })
      vim.api.nvim_create_autocmd("BufWritePre", {
        group = format_group,
        buffer = bufnr,
        callback = function()
          vim.lsp.buf.format({ bufnr = bufnr, async = false })
        end,
      })
    end

    vim.notify("LSP Attached: " .. client.name)
  end,
})

vim.lsp.enable({
  'lua_ls',
  'jsonls',
  'gopls',
})

vim.cmd([[colorscheme catppuccin]])
