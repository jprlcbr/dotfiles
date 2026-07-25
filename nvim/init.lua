local opt = vim.opt

opt.relativenumber = true
opt.wildmenu = true
opt.hlsearch = true
opt.ignorecase = true
opt.smartcase = true
opt.confirm = true
opt.clipboard = "unnamedplus"
opt.background = "dark"
opt.termguicolors = true

opt.tabstop = 4
opt.shiftwidth = 4
opt.autoindent = true
opt.smartindent = true

vim.g.mapleader = " "
vim.g.maplocalleader = " "

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)
vim.g.AutoPairsMapCR = 0

require("lazy").setup({
  "vimwiki/vimwiki",
  "preservim/nerdtree",
  "jiangmiao/auto-pairs",
  "tpope/vim-fugitive",

  {
    "mason-org/mason.nvim",
    opts = {}
},

  {
    "L3MON4D3/LuaSnip",
    version = "v2.*",
    dependencies = { "rafamadriz/friendly-snippets" },
    config = function()
      require("luasnip.loaders.from_vscode").lazy_load()
      require("luasnip.loaders.from_snipmate").lazy_load()
    end,
  },

  {
    "neoclide/coc.nvim",
    branch = "release",
    config = function()
      local function check_backspace()
        local col = vim.fn.col(".") - 1
        return col == 0 or vim.fn.getline("."):sub(col, col):match("%s") ~= nil
      end

      local opts = { silent = true, expr = true, replace_keycodes = false }

      vim.keymap.set("i", "<TAB>", function()
        if vim.fn["coc#pum#visible"]() == 1 then
          return vim.fn["coc#pum#next"](1)
        elseif check_backspace() then
          return vim.api.nvim_replace_termcodes("<Tab>", true, true, true)
        else
          return vim.fn["coc#refresh"]()
        end
      end, opts)

      vim.keymap.set("i", "<S-TAB>", function()
        if vim.fn["coc#pum#visible"]() == 1 then
          return vim.fn["coc#pum#prev"](1)
        else
          return vim.api.nvim_replace_termcodes("<C-h>", true, true, true)
        end
      end, opts)

      vim.keymap.set("i", "<CR>", function()
        if vim.fn["coc#pum#visible"]() == 1 then
          return vim.fn["coc#pum#confirm"]()
        else
          return vim.api.nvim_replace_termcodes("<CR>", true, true, true)
        end
      end, opts)
    end,
  },

  {
    "vimcolorschemes/olive-crt.nvim",
    priority = 1000,
    config = function()
      vim.cmd("colorscheme olive-crt")
    end,
  },
})

vim.keymap.set("n", "<C-n>", ":NERDTreeToggle<CR>", { silent = true, noremap = true })
