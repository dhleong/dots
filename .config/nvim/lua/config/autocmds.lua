-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
-- Add any additional autocmds here

-- -- For some reason, the autochdir option causes wacky behavior
-- --  with netrw, with this repro:
-- --   - open a file
-- --   - :vsp
-- --   - go up a dir via - and vinegar until you can open another dir
-- --   - when you open another subdir, netrw will fill the whole tabpage,
-- --       and the original buffer's contents will be overwritten
-- vim.cmd([[
--   augroup AutoChdir
--     autocmd!
--     autocmd BufEnter * silent! lcd %:p:h
--   augroup END
-- ]])

-- Copies made inside a :terminal (e.g. tmux's copy-mode `y`) arrive as OSC 52
-- sequences, which nvim's terminal emulator doesn't forward to the outer
-- terminal. Catch them and put them on the system clipboard ourselves.
vim.api.nvim_create_autocmd("TermRequest", {
  group = vim.api.nvim_create_augroup("dhleong_term_osc52", { clear = true }),
  desc = "Handle OSC 52 clipboard writes from terminal buffers",
  callback = function(args)
    local seq = args.data and args.data.sequence
    if type(seq) ~= "string" then
      return
    end
    -- OSC 52 ; <selections> ; <base64 data>  (a "?" payload is a read query)
    local payload = seq:match("^\27%]52;[^;]*;(.*)$")
    if not payload or payload == "?" then
      return
    end
    local ok, text = pcall(vim.base64.decode, payload)
    if not ok then
      return
    end
    local lines = vim.split(text, "\n", { plain = true })
    vim.fn.setreg("+", lines)
    vim.fn.setreg("*", lines)
  end,
})
