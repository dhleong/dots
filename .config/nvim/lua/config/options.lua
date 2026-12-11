-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Support loading lua modules from my current nvim config:
-- (Eventually should migrate these in, probably)
vim.opt.rtp:prepend(vim.env.HOME .. "/.old-nvim/nvim")

vim.g.autoformat = true
vim.g.root_spec = { "lsp", { ".git", "lua" }, "cwd" }

-- ======= Global behavior ================================

-- Unload buffers when all windows are abandoned
vim.o.hidden = false

vim.o.autochdir = true

-- ======= Indent-related ===================================

vim.o.autoindent = true
vim.o.copyindent = true -- copy the previous indentation on autoindenting

-- 4 space indents
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true

-- ======= Search handling ==================================

vim.o.incsearch = true
vim.o.ignorecase = true -- ignore case in search....
vim.o.smartcase = true -- but if we WANT case, use it

-- ======= Editing tweaks ===================================

vim.o.clipboard = "unnamedplus" -- Sync with system clipboard

if vim.env.SSH_TTY and vim.fn.has("nvim-0.10") == 1 then
  -- Remote: no local clipboard tool, so use nvim's builtin OSC 52 provider
  -- (copy only; reading would hang waiting for the terminal). Under tmux this
  -- needs `allow-passthrough`/`set-clipboard` (see .tmux.conf).
  vim.g.clipboard = {
    name = "OSC 52",
    copy = {
      ["+"] = require("vim.ui.clipboard.osc52").copy("+"),
      ["*"] = require("vim.ui.clipboard.osc52").copy("*"),
    },
    paste = {
      ["+"] = function() return { vim.fn.split(vim.fn.getreg(""), "\n"), vim.fn.getregtype("") } end,
      ["*"] = function() return { vim.fn.split(vim.fn.getreg(""), "\n"), vim.fn.getregtype("") } end,
    },
  }
end
-- Locally (even inside tmux), nvim's default provider (pbcopy/pbpaste) is used.

-- Support moving onto folds with eg {} without opening them
vim.opt.foldopen:remove({ "block" })

-- ======= Visual tweaks ====================================

-- adjust splits behaviour
vim.o.splitright = true -- horizontal splits should not open on the left...
vim.o.equalalways = false -- 'no equal always'--don't resize my splits!

-- show horrid tabs
vim.o.list = true
vim.o.listchars = "tab:»·,trail:·"

-- ======= Undo management ==================================

-- Persist undo, but don't pollute the file system
local undodir = vim.env.HOME .. "/.local/share/nvim/.tmp/undo"
if not vim.fn.isdirectory(undodir) then
  -- Make the directory
  vim.fn.mkdir(undodir, "p")
end
vim.o.undodir = undodir
vim.o.undofile = true

-- ======= LazyVim config ===================================

vim.g.lazyvim_picker = "fzf"

-- vim.g.lazyvim_rust_diagnostics = "bacon-ls"

-- ======= Misc =============================================

if vim.fn.executable("/bin/zsh") ~= 0 then
  vim.go.shell = "/bin/zsh"
end

-- ======= temp ===========================================

vim.g["test#custom_runners"] = vim.tbl_extend("keep", vim.g["test#custom_runners"] or {}, {
  GDScript = {
    "GUT",
  },
})
