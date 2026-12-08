-- File manager specific binding
-- local function setup_file_manager_binding()
--   local filetypes = { "NvimTree", "neo-tree", "oil", "minifiles", "netrw" }
--   for _, ft in ipairs(filetypes) do
--     vim.api.nvim_create_autocmd("FileType", {
--       pattern = ft,
--       callback = function()
--         vim.keymap.set("n", "<leader>as", "<cmd>ClaudeCodeTreeAdd<cr>", { noremap = true, silent = true, desc = "Add file", buffer = true })
--       end,
--     })
--   end
-- end

-- setup_file_manager_binding()

-- -- Accept/deny the current diff AND immediately tear down its diff windows/buffers.
-- --
-- -- By default claudecode.nvim only marks the diff as saved/rejected on accept/deny
-- -- and waits for Claude to send a `closeTab` request before closing the windows
-- -- (see diff.lua `_resolve_diff_as_saved`). When that request is slow or missing,
-- -- accepted diffs pile up as extra vertical splits. `close_diff_by_tab_name` runs
-- -- the same cleanup locally and is idempotent, so a later `closeTab` is a harmless
-- -- no-op.
-- local function resolve_and_close_diff(action)
--   local ok, diff = pcall(require, "claudecode.diff")
--   if not ok then
--     return
--   end

--   -- Capture the tab name before resolving, straight from the diff buffer.
--   local tab_name = vim.b[vim.api.nvim_get_current_buf()].claudecode_diff_tab_name

--   if action == "accept" then
--     diff.accept_current_diff()
--   else
--     diff.deny_current_diff()
--   end

--   if tab_name then
--     pcall(diff.close_diff_by_tab_name, tab_name)
--   end
-- end

-- vim.api.nvim_create_user_command("ClaudeCodeDiffAcceptClose", function()
--   resolve_and_close_diff("accept")
-- end, { desc = "Accept the current Claude diff and close its windows" })

-- vim.api.nvim_create_user_command("ClaudeCodeDiffDenyClose", function()
--   resolve_and_close_diff("deny")
-- end, { desc = "Reject the current Claude diff and close its windows" })
