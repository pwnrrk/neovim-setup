-- ~/.config/nvim/after/plugin/ui.lua

require("nvim-tree").setup({
  actions = {
    open_file = {
      quit_on_open = true
    }
  }
})

require("bufferline").setup({
  options = {
    mode = "buffers", -- buffers | tabs
    numbers = "none",
    diagnostics = "nvim_lsp",
    separator_style = "thin", -- slant | thick | thin
    show_buffer_close_icons = true,
    show_close_icon = false,
    always_show_bufferline = true,
    offsets = {
      {
        filetype = "NvimTree",
        text = "File Explorer",
        highlight = "Directory",
        separator = true,
      },
    },
  },
})

local telescope = require("telescope")
local actions = require("telescope.actions")
local builtin = require("telescope.builtin")

telescope.setup({
  defaults = {
    prompt_prefix = "   ",
    selection_caret = "❯ ",
    entry_prefix = "  ",
    sorting_strategy = "ascending",
    layout_strategy = "horizontal",
    layout_config = {
      horizontal = {
        prompt_position = "top",
        preview_width = 0.55,
        results_width = 0.8,
      },
      width = 0.9,
      height = 0.85,
      preview_cutoff = 120,
    },
    border = true,
    winblend = 0,
    mappings = {
      i = {
        ["<Esc>"] = actions.close,
        ["<C-j>"] = actions.move_selection_next,
        ["<C-k>"] = actions.move_selection_previous,
      },
    },
  },

  pickers = {
    find_files = {
      hidden = true,
    },
  },
})

local function get_hl(name, attr)
  local hl = vim.api.nvim_get_hl(0, { name = name, link = false })
  return hl[attr] and string.format('#%06x', hl[attr]) or nil
end

local colors = {
  -- bg     = get_hl('TabLine', 'bg') or get_hl('Normal', 'bg') or '#1e1e1e',
  bg = '#00000000',
  fg     = get_hl('Normal', 'fg') or '#ffffff',
  fg_dim = get_hl('Comment', 'fg') or '#808080',
}

local vscode_theme = {
  normal = {
    a = { bg = colors.bg, fg = colors.fg },
    b = { bg = colors.bg, fg = colors.fg },
    c = { bg = colors.bg, fg = colors.fg_dim },
  },
  insert   = { a = { bg = colors.bg, fg = colors.fg } },
  visual   = { a = { bg = colors.bg, fg = colors.fg } },
  replace  = { a = { bg = colors.bg, fg = colors.fg } },
  command  = { a = { bg = colors.bg, fg = colors.fg } },
  inactive = {
    a = { bg = colors.bg_alt, fg = colors.fg_dim },
    b = { bg = colors.bg_alt, fg = colors.fg_dim },
    c = { bg = colors.bg_alt, fg = colors.fg_dim },
  },
}

require("lualine").setup{
  options = {
    theme = vscode_theme,
    component_separators = '',
    section_separators = '',   -- flat, no arrows — key VS Code trait
    globalstatus = true,       -- single statusline across all splits, like VS Code
  },
  sections = {
    lualine_a = {},
    lualine_b = {
      {
        'branch',
        -- icon = '',
      },
      {
        'diff'
      },
      {
        'diagnostics',
      },
    },
    lualine_c = {
      -- {
      --   'filename',
      --   path = 0, -- just filename, no path (VS Code shows this in the tab, not status bar)
      --   symbols = { modified = ' ●', readonly = ' 🔒' },
      -- },
    },
    lualine_x = {
      { 'location', icon = '' }, -- line:col, VS Code style
    },
    lualine_y = {
      'encoding',
      { 'fileformat', symbols = { unix = 'LF', dos = 'CRLF', mac = 'CR' } },
    },
    lualine_z = {
      'filetype',
    },
  },
  inactive_sections = {
    lualine_c = { { 'filename', path = 0 } },
    lualine_x = { 'location' },
  },
}

require("gitsigns").setup()
require("Comment").setup()
require("ibl").setup({
  indent = { char = "│" },
})

-- Built-in options
vim.opt.number = true
-- vim.opt.tabstop = 2       -- number of visual spaces per TAB
-- vim.opt.shiftwidth = 2   -- spaces used for autoindent
-- vim.opt.softtabstop = 2  -- spaces inserted when pressing TAB
vim.opt.expandtab = true -- convert TAB to spaces
vim.opt.clipboard = "unnamedplus"
vim.opt.wrap = false
vim.opt.autoread = true

local transparent = require('transparent')
transparent.setup({
  groups = {
    'Normal', 'NormalNC', 'Comment', 'Constant', 'Special', 'Identifier',
    'Statement', 'PreProc', 'Type', 'Underlined', 'Todo', 'String', 'Function',
    'Conditional', 'Repeat', 'Operator', 'Structure', 'LineNr', 'NonText',
    'SignColumn', 'CursorLine', 'CursorLineNr', 'StatusLine', 'StatusLineNC',
    'EndOfBuffer',
  },
  extra_groups = {
    "WinBar",
    "WinBarNC",
  },
  exclude_groups = {},
  on_clear = function() end,
})
transparent.clear_prefix("BufferLine")
transparent.clear_prefix("NvimTree")
transparent.clear_prefix("TabLine")
transparent.clear_prefix("DropBar")


