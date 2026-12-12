local builtin = require("telescope.builtin")

-- Switch buffers
vim.keymap.set("n", "<Tab>", ":BufferLineCycleNext<CR>")
vim.keymap.set("n", "<S-Tab>", ":BufferLineCyclePrev<CR>")

-- Close buffer
vim.keymap.set("n", "<leader>bd", ":bdelete<CR>")

-- Pick buffer by letter
vim.keymap.set("n", "<leader>bp", ":BufferLinePick<CR>")

-- Find files
vim.keymap.set("n", "<C-p>", builtin.find_files, { desc = "Find files" })
vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Find files" })

-- Live grep (search text in files)
vim.keymap.set("n", "<C-f>", builtin.live_grep, { desc = "Find text" })
vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Live grep" })

-- Open buffers
vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Find buffers" })

-- Help
vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Help tags" })

-- Search visual selection (live grep / find files)
local function get_visual_selection()
  local mode = vim.fn.mode()
  local region = vim.fn.getregion(vim.fn.getpos("v"), vim.fn.getpos("."), { type = mode })
  vim.api.nvim_feedkeys(vim.keycode("<Esc>"), "nx", false)
  return table.concat(region, " ")
end

vim.keymap.set("v", "<C-f>", function()
  builtin.live_grep({ default_text = get_visual_selection() })
end, { desc = "Find selected text" })
vim.keymap.set("v", "<leader>fg", function()
  builtin.live_grep({ default_text = get_visual_selection() })
end, { desc = "Live grep selection" })
vim.keymap.set("v", "<leader>ff", function()
  builtin.find_files({ default_text = get_visual_selection() })
end, { desc = "Find files by selection" })

-- Nvim Tree
vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>")

-- Buffer
vim.keymap.set("n", "<leader>w", ":w<CR>")
vim.keymap.set("n", "<leader>q", ":q<CR>")

-- Copy "@relative/path#L<start>-<end>" for the current buffer's file (Copilot CLI ref)
local function copilot_ref()
  local path = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(0), ":.")
  if path == "" then
    vim.notify("Buffer has no file", vim.log.levels.WARN)
    return
  end

  local mode = vim.fn.mode()
  local ref
  if mode == "v" or mode == "V" or mode == "\22" then
    local s, e = vim.fn.line("v"), vim.fn.line(".")
    if s > e then s, e = e, s end
    ref = (s == e) and ("@%s#L%d"):format(path, s) or ("@%s#L%d-%d"):format(path, s, e)
    vim.api.nvim_feedkeys(vim.keycode("<Esc>"), "n", false) -- leave visual mode
  else
    ref = ("@%s#L%d"):format(path, vim.fn.line("."))
  end

  vim.fn.setreg("+", ref)
  vim.notify("Copied: " .. ref)
end

vim.keymap.set({ "n", "x" }, "<leader>cr", copilot_ref, { desc = "Copy Copilot CLI file/range ref" })

