-- Companion settings for code-preview.nvim.
--
-- The agent writes the file to disk *after* you accept in its CLI, so open
-- buffers need to pick the change up on their own. Without this, an accepted
-- edit stays invisible in Neovim until you :e! the buffer.
vim.o.autoread = true

vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold" }, {
  group = vim.api.nvim_create_augroup("CodePreviewAutoread", { clear = true }),
  command = "checktime",
  desc = "Reload buffers changed on disk (e.g. by an AI agent)",
})
