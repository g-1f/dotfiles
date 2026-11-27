
-- 1. Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({ "git", "clone", "--filter=blob:none", "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath })
end
vim.opt.rtp:prepend(lazypath)

local my_theme = {
  bg             = "#232425",
  fg             = "#CCCCC8",
  black          = "#3B3E40",
  red            = "#BC847C",
  green          = "#7CA090",
  yellow         = "#BEA86C",
  blue           = "#82A8C4",
  magenta        = "#CCA0AD",
  cyan           = "#88BCB4",
  white          = "#D8D8D4",
  bright_black   = "#8E8E88",
  bright_red     = "#CC8F88",
  bright_green   = "#90C8A4",
  bright_yellow  = "#D6C484",
  bright_blue    = "#A0C4E0",
  bright_magenta = "#E4B8C4",
  bright_cyan    = "#96D4C8",
  bright_white   = "#E8EAE6",
  surface0       = "#2C2E30",
  surface1       = "#35373A",
  selection      = "#3E4247",
  border         = "#484B4F",
  overlay1       = "#727578",
  comment        = "#8E8E88",
  peach          = "#CCA58E",
}

-- 3. Core Color Engine
local function apply_my_theme()
  local hl = vim.api.nvim_set_hl

  vim.cmd("highlight clear")
  if vim.fn.exists("syntax_on") then vim.cmd("syntax reset") end
  vim.o.termguicolors = true
  vim.g.colors_name = "my_theme"

  -- Base UI
  hl(0, "Normal", { fg = my_theme.fg, bg = my_theme.bg })
  hl(0, "NormalFloat", { fg = my_theme.fg, bg = my_theme.surface0 })
  hl(0, "FloatBorder", { fg = my_theme.border, bg = my_theme.surface0 })
  hl(0, "LineNr", { fg = my_theme.comment })
  hl(0, "CursorLine", { bg = my_theme.surface0 })
  hl(0, "CursorLineNr", { fg = my_theme.cyan, bold = true })
  hl(0, "Visual", { bg = my_theme.selection })
  hl(0, "Search", { fg = my_theme.bg, bg = my_theme.bright_yellow })
  hl(0, "IncSearch", { fg = my_theme.bg, bg = my_theme.bright_cyan })
  hl(0, "VertSplit", { fg = my_theme.border, bg = my_theme.bg })
  hl(0, "SignColumn", { bg = my_theme.bg })
  hl(0, "Pmenu", { fg = my_theme.fg, bg = my_theme.surface1 })
  hl(0, "PmenuSel", { fg = my_theme.bg, bg = my_theme.cyan })
  hl(0, "StatusLine", { fg = my_theme.fg, bg = my_theme.surface1 })
  hl(0, "StatusLineNC", { fg = my_theme.comment, bg = my_theme.bg })
  hl(0, "TabLine", { fg = my_theme.comment, bg = my_theme.surface1 })
  hl(0, "TabLineSel", { fg = my_theme.cyan, bg = my_theme.bg })
  hl(0, "TabLineFill", { bg = my_theme.bg })

  -- Standard Syntax Highlighting (Cool Slate & Sage)
  hl(0, "Comment", { fg = my_theme.comment, italic = true })
  hl(0, "Constant", { fg = my_theme.magenta })
  hl(0, "String", { fg = my_theme.green })
  hl(0, "Character", { fg = my_theme.green })
  hl(0, "Number", { fg = my_theme.magenta })
  hl(0, "Boolean", { fg = my_theme.magenta })
  hl(0, "Float", { fg = my_theme.magenta })
  hl(0, "Identifier", { fg = my_theme.fg })
  hl(0, "Function", { fg = my_theme.cyan })
  hl(0, "Statement", { fg = my_theme.blue })
  hl(0, "Conditional", { fg = my_theme.blue })
  hl(0, "Repeat", { fg = my_theme.blue })
  hl(0, "Label", { fg = my_theme.blue })
  hl(0, "Operator", { fg = my_theme.blue })
  hl(0, "Keyword", { fg = my_theme.blue })
  hl(0, "Exception", { fg = my_theme.blue })
  hl(0, "PreProc", { fg = my_theme.peach })
  hl(0, "Type", { fg = my_theme.yellow })
  hl(0, "Special", { fg = my_theme.bright_cyan })
  hl(0, "Underlined", { underline = true })
  hl(0, "Error", { fg = my_theme.bright_red, bg = my_theme.bg, bold = true })
  hl(0, "Todo", { fg = my_theme.bg, bg = my_theme.yellow, bold = true })

  -- Treesitter Syntax Highlighting
  hl(0, "@variable", { fg = my_theme.fg })
  hl(0, "@variable.builtin", { fg = my_theme.red, italic = true })
  hl(0, "@variable.parameter", { fg = my_theme.bright_blue, italic = true })
  hl(0, "@variable.member", { fg = my_theme.fg })
  hl(0, "@constant", { fg = my_theme.magenta })
  hl(0, "@constant.builtin", { fg = my_theme.red, italic = true })
  hl(0, "@module", { fg = my_theme.fg })
  hl(0, "@string", { fg = my_theme.green })
  hl(0, "@string.escape", { fg = my_theme.bright_cyan })
  hl(0, "@string.regex", { fg = my_theme.bright_cyan })
  hl(0, "@character", { fg = my_theme.green })
  hl(0, "@number", { fg = my_theme.magenta })
  hl(0, "@boolean", { fg = my_theme.magenta })
  hl(0, "@float", { fg = my_theme.magenta })
  hl(0, "@function", { fg = my_theme.cyan })
  hl(0, "@function.builtin", { fg = my_theme.cyan })
  hl(0, "@function.call", { fg = my_theme.cyan })
  hl(0, "@function.method", { fg = my_theme.cyan })
  hl(0, "@function.method.call", { fg = my_theme.cyan })
  hl(0, "@constructor", { fg = my_theme.yellow })
  hl(0, "@keyword", { fg = my_theme.blue })
  hl(0, "@keyword.function", { fg = my_theme.blue })
  hl(0, "@keyword.return", { fg = my_theme.blue })
  hl(0, "@keyword.operator", { fg = my_theme.blue })
  hl(0, "@keyword.import", { fg = my_theme.blue })
  hl(0, "@keyword.conditional", { fg = my_theme.blue })
  hl(0, "@keyword.repeat", { fg = my_theme.blue })
  hl(0, "@keyword.exception", { fg = my_theme.blue })
  hl(0, "@operator", { fg = my_theme.blue })
  hl(0, "@punctuation", { fg = my_theme.overlay1 })
  hl(0, "@punctuation.bracket", { fg = my_theme.overlay1 })
  hl(0, "@punctuation.delimiter", { fg = my_theme.overlay1 })
  hl(0, "@punctuation.special", { fg = my_theme.cyan })
  hl(0, "@type", { fg = my_theme.yellow })
  hl(0, "@type.builtin", { fg = my_theme.yellow })
  hl(0, "@type.definition", { fg = my_theme.yellow })
  hl(0, "@property", { fg = my_theme.fg })
  hl(0, "@attribute", { fg = my_theme.peach })
  hl(0, "@attribute.builtin", { fg = my_theme.peach })
  hl(0, "@tag", { fg = my_theme.cyan })
  hl(0, "@tag.builtin", { fg = my_theme.blue })
  hl(0, "@tag.attribute", { fg = my_theme.bright_blue, italic = true })
  hl(0, "@tag.delimiter", { fg = my_theme.overlay1 })
  hl(0, "@comment", { fg = my_theme.comment, italic = true })

  -- LSP Semantic Tokens (keep Python/TS LSP aligned with Treesitter)
  hl(0, "@lsp.type.parameter", { link = "@variable.parameter" })
  hl(0, "@lsp.type.property", { link = "@property" })
  hl(0, "@lsp.type.variable", { link = "@variable" })
  hl(0, "@lsp.type.decorator", { link = "@attribute" })

  -- Diagnostics
  hl(0, "DiagnosticError", { fg = my_theme.bright_red })
  hl(0, "DiagnosticWarn", { fg = my_theme.yellow })
  hl(0, "DiagnosticInfo", { fg = my_theme.blue })
  hl(0, "DiagnosticHint", { fg = my_theme.cyan })
  hl(0, "DiagnosticUnderlineError", { undercurl = true, sp = my_theme.bright_red })
  hl(0, "DiagnosticUnderlineWarn", { undercurl = true, sp = my_theme.yellow })

  -- Git Signs
  hl(0, "GitSignsAdd", { fg = my_theme.green })
  hl(0, "GitSignsChange", { fg = my_theme.yellow })
  hl(0, "GitSignsDelete", { fg = my_theme.red })

  -- Telescope
  hl(0, "TelescopeNormal", { fg = my_theme.fg, bg = my_theme.surface0 })
  hl(0, "TelescopeBorder", { fg = my_theme.border, bg = my_theme.surface0 })
  hl(0, "TelescopeSelection", { bg = my_theme.surface1 })
  hl(0, "TelescopeMatching", { fg = my_theme.bright_cyan, bold = true })

  -- NvimTree
  hl(0, "NvimTreeNormal", { fg = my_theme.fg, bg = my_theme.bg })
  hl(0, "NvimTreeFolderIcon", { fg = my_theme.blue })
  hl(0, "NvimTreeFolderName", { fg = my_theme.blue })
  hl(0, "NvimTreeOpenedFolderName", { fg = my_theme.bright_blue })
  hl(0, "NvimTreeGitDirty", { fg = my_theme.yellow })
  hl(0, "NvimTreeGitNew", { fg = my_theme.green })

  -- Terminal Colors
  local terminal_colors = {
    my_theme.black, my_theme.red, my_theme.green, my_theme.yellow, my_theme.blue, my_theme.magenta, my_theme.cyan, my_theme.white,
    my_theme.bright_black, my_theme.bright_red, my_theme.bright_green, my_theme.bright_yellow, my_theme.bright_blue, my_theme.bright_magenta, my_theme.bright_cyan, my_theme.bright_white
  }
  for i, color in ipairs(terminal_colors) do
    vim.g["terminal_color_" .. (i - 1)] = color
  end
end

-- 4. General Settings
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.encoding = "utf-8"
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.hlsearch = true
vim.opt.clipboard = "unnamedplus"
vim.opt.termguicolors = true
vim.opt.cursorline = true
vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.updatetime = 250
vim.g.mapleader = " "

-- 5. Key Mappings
vim.keymap.set("i", "<C-v>", "<C-r>+", { noremap = true })
vim.keymap.set("v", "<C-c>", '"+y', { noremap = true })
vim.keymap.set("n", "<C-h>", "<C-w>h", { noremap = true })
vim.keymap.set("n", "<C-j>", "<C-w>j", { noremap = true })
vim.keymap.set("n", "<C-k>", "<C-w>k", { noremap = true })
vim.keymap.set("n", "<C-l>", "<C-w>l", { noremap = true })
vim.keymap.set("n", "<Esc>", ":noh<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", { desc = "Live grep" })
vim.keymap.set("n", "<leader>fb", "<cmd>Telescope buffers<cr>", { desc = "Buffers" })

-- 6. Plugins
require("lazy").setup({
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = { { "<leader>e", "<cmd>NvimTreeToggle<cr>" } },
    config = function()
      require("nvim-tree").setup({
        renderer = {
          highlight_git = true,
          icons = { glyphs = { git = { unstaged = "●", staged = "●", untracked = "★" } } },
        },
      })
    end,
  },

  {
    "nvim-lualine/lualine.nvim",
    config = function()
      require("lualine").setup({
        options = {
          theme = {
            normal = {
              a = { fg = my_theme.bg, bg = my_theme.cyan, gui = "bold" },
              b = { fg = my_theme.fg, bg = my_theme.surface1 },
              c = { fg = my_theme.fg, bg = my_theme.bg },
            },
            insert = { a = { fg = my_theme.bg, bg = my_theme.green, gui = "bold" } },
            visual = { a = { fg = my_theme.bg, bg = my_theme.magenta, gui = "bold" } },
            replace = { a = { fg = my_theme.bg, bg = my_theme.red, gui = "bold" } },
            command = { a = { fg = my_theme.bg, bg = my_theme.yellow, gui = "bold" } },
            inactive = { a = { fg = my_theme.comment, bg = my_theme.bg } },
          },
          component_separators = "",
          section_separators = "",
        },
      })
    end,
  },

  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      require("telescope").setup({
        defaults = {
          prompt_prefix = " ",
          selection_caret = " ",
        }
      })
    end,
  },

  { "neovim/nvim-lspconfig", config = function()
    vim.lsp.config("pyright", {
      cmd = { "pyright-langserver", "--stdio" },
      filetypes = { "python" },
      root_markers = { "pyproject.toml", "setup.py", "requirements.txt", ".git" },
    })
    
    vim.lsp.config("nil_ls", {
      cmd = { "nil" },
      filetypes = { "nix" },
      root_markers = { "flake.nix", ".git" },
    })
    
    vim.lsp.enable({ "pyright", "nil_ls" })
  end },
  { "hrsh7th/nvim-cmp" },
  { "lewis6991/gitsigns.nvim", config = function() require("gitsigns").setup() end },
  { "norcalli/nvim-colorizer.lua", config = function() require("colorizer").setup() end },
  { "windwp/nvim-autopairs", config = function() require("nvim-autopairs").setup() end },
  { "numToStr/Comment.nvim", config = function() require("Comment").setup() end },
  
  -- Treesitter (new API)
  { "nvim-treesitter/nvim-treesitter", 
    build = ":TSUpdate", 
    config = function()
      require("nvim-treesitter").setup({
        ensure_installed = { "python", "lua", "nix", "markdown", "json", "yaml" },
      })
    end 
  },
  
  -- Completion
  { "hrsh7th/cmp-nvim-lsp" },
  { "hrsh7th/cmp-buffer" },
  { "hrsh7th/cmp-path" },
  { "L3MON4D3/LuaSnip" },
  
  -- Quick file switching
  { "ThePrimeagen/harpoon", branch = "harpoon2" },
  
  -- Keybind hints
  { "folke/which-key.nvim" },
})

vim.api.nvim_create_autocmd("User", {
    pattern = "LazyDone",
    callback = apply_my_theme,
  })

apply_my_theme()
